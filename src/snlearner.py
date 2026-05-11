import math
import random
from copy import deepcopy

from automata import MatrixNFA

# ==============================
# Helper utilities
# ==============================

def _normalize_word(w):
    """
    Normalise a word into a list of letters compatible with NFA.membership.

    - If w is a string, we treat it as a sequence of characters.
    - If w is already a list/tuple, we leave it as is.
    """
    if isinstance(w, str):
        return list(w)
    elif isinstance(w, (list, tuple)):
        return list(w)
    else:
        raise TypeError(f"Unsupported word type: {type(w)}")


def _dfa_from_repr(alphabet, trans, acc):
    """
    Build a deterministic MatrixNFA from a transition table and accepting set.

    alphabet : list of letters
    trans    : list of dicts, length = n_states
               trans[q][a] = q'   (int)
    acc      : set of accepting states
    """
    mat = []
    for q in range(len(trans)):
        row = {}
        for a in alphabet:
            dst = trans[q][a]
            row.setdefault(a, []).append(dst)
        mat.append(row)
    return MatrixNFA(init=[0], acc=list(acc), mat=mat, alpha=alphabet)


def _random_dfa(alphabet, n_states, acc_prob=0.5, rng=None):
    """
    Create a random deterministic, total DFA with n_states over 'alphabet'.

    Returns (trans, acc):
      - trans[q][a] = q'
      - acc is a set of states
    """
    if rng is None:
        rng = random

    trans = []
    for q in range(n_states):
        row = {}
        for a in alphabet:
            row[a] = rng.randrange(n_states)
        trans.append(row)

    acc = {q for q in range(n_states) if rng.random() < acc_prob}
    return trans, acc


def _score_dfa(alphabet, trans, acc, pos, neg, inductive, lambda_ind=1.0):
    """
    Compute the score (number of violations) for a deterministic DFA.

    pos, neg: lists of words
    inductive: list of pairs (u, v) meaning:
               "if u is accepted, v must also be accepted"

    lambda_ind: weight for each inductive violation
    """
    auto = _dfa_from_repr(alphabet, trans, acc)

    def accepts(w):
        return auto.membership(_normalize_word(w))

    cost = 0

    # misclassified positives
    for w in pos:
        if not accepts(w):
            cost += 1

    # misclassified negatives
    for w in neg:
        if accepts(w):
            cost += 1

    # inductive implications
    for (u, v) in inductive:
        if accepts(u) and not accepts(v):
            cost += lambda_ind

    return cost


def _random_neighbor(alphabet, trans, acc, rng=None, flip_accept_prob=0.5):
    """
    Generate a neighbouring DFA by:
      - with prob flip_accept_prob: flip accepting status of random state
      - otherwise: change target of a random transition (q, a).
    """
    if rng is None:
        rng = random

    n_states = len(trans)
    new_trans = deepcopy(trans)
    new_acc = set(acc)

    if rng.random() < flip_accept_prob:
        # Flip acceptance of a random state
        q = rng.randrange(n_states)
        if q in new_acc:
            new_acc.remove(q)
        else:
            new_acc.add(q)
    else:
        # Change a random transition target
        q = rng.randrange(n_states)
        a = rng.choice(alphabet)
        new_trans[q][a] = rng.randrange(n_states)

    return new_trans, new_acc


def compute_accuracies(auto, pos, neg, inductive):
    """Return (acc_pos, acc_neg, acc_ind, total_acc) in [0,1]."""
    def accepts(w):
        return auto.membership(_normalize_word(w))

    if pos:
        correct_pos = sum(1 for w in pos if accepts(w))
        acc_pos = correct_pos / len(pos)
    else:
        acc_pos = 1.0

    if neg:
        correct_neg = sum(1 for w in neg if not accepts(w))
        acc_neg = correct_neg / len(neg)
    else:
        acc_neg = 1.0

    if inductive:
        total_ind = len(inductive)
        correct_ind = 0
        for (u, v) in inductive:
            if not accepts(u):
                # implication vacuously true
                correct_ind += 1
            elif accepts(v):
                correct_ind += 1
        acc_ind = correct_ind / total_ind
    else:
        acc_ind = 1.0

    # simple average of the three; you can change this
    total_acc = (acc_pos + acc_neg + acc_ind) / 3.0
    return acc_pos, acc_neg, acc_ind, total_acc


# ==============================
# Simulated annealing
# ==============================

def simulated_annealing_learn_dfa(
    alphabet,
    pos_samples,
    neg_samples,
    inductive_samples,
    n_states=4,
    steps=10_000,
    start_temp=5.0,
    end_temp=0.01,
    lambda_ind=1.0,
    seed=None,
    verbose=False,
    n_restarts=5,
    early_stop_at_zero=True,
):
    """
    Learn a deterministic MatrixNFA by simulated annealing (with restarts).

    Parameters
    ----------
    alphabet : list
        List of letters, e.g. ['a', 'b'].
    pos_samples : list
        Words that should be accepted.
    neg_samples : list
        Words that should be rejected.
    inductive_samples : list of pairs (u, v)
        Inductive implications: if u is accepted, then v should also be accepted.
    n_states : int
        Number of DFA states to search over.
    steps : int
        Number of SA iterations per restart.
    start_temp : float
        Initial temperature.
    end_temp : float
        Final temperature (geometric cooling).
    lambda_ind : float
        Weight for each inductive violation in the cost.
    seed : int or None
        Random seed.
    verbose : bool
        If True, print progress and best scores.
    n_restarts : int
        Number of independent SA runs; we keep the globally best DFA.
    early_stop_at_zero : bool
        If True, stop a restart as soon as best_score == 0.

    Returns
    -------
    best_auto : MatrixNFA
        The best DFA found (as MatrixNFA).
    best_score : float
        Its cost on the given samples.
    """
    base_rng = random.Random(seed)

    global_best_trans = None
    global_best_acc = None
    global_best_score = float("inf")

    for restart in range(n_restarts):
        # Derive a per-restart seed for reproducibility
        restart_seed = base_rng.randint(0, 2**31 - 1)
        rng = random.Random(restart_seed)

        # Initial random DFA for this restart
        cur_trans, cur_acc = _random_dfa(alphabet, n_states, rng=rng)
        cur_score = _score_dfa(
            alphabet, cur_trans, cur_acc,
            pos_samples, neg_samples, inductive_samples,
            lambda_ind=lambda_ind
        )

        best_trans, best_acc = deepcopy(cur_trans), set(cur_acc)
        best_score = cur_score

        # Geometric cooling schedule
        if steps <= 1:
            cooling_factor = 1.0
        else:
            cooling_factor = (end_temp / start_temp) ** (1.0 / max(steps - 1, 1))

        T = start_temp

        if verbose:
            print(f"=== Restart {restart+1}/{n_restarts}, "
                  f"init_score={cur_score}, seed={restart_seed} ===")

        for it in range(steps):
            neigh_trans, neigh_acc = _random_neighbor(alphabet, cur_trans, cur_acc, rng=rng)
            neigh_score = _score_dfa(
                alphabet, neigh_trans, neigh_acc,
                pos_samples, neg_samples, inductive_samples,
                lambda_ind=lambda_ind
            )

            delta = neigh_score - cur_score
            if delta <= 0:
                accept = True
            else:
                # Accept with probability exp(-Δ/T)
                accept = (rng.random() < math.exp(-delta / max(T, 1e-12)))

            if accept:
                cur_trans, cur_acc, cur_score = neigh_trans, neigh_acc, neigh_score

            if cur_score < best_score:
                best_trans, best_acc, best_score = deepcopy(cur_trans), set(cur_acc), cur_score
                if verbose:
                    print(f"  [restart {restart+1}] it={it}, "
                          f"T={T:.4f}, NEW LOCAL BEST score={best_score}")

            T *= cooling_factor

            if early_stop_at_zero and best_score == 0:
                if verbose:
                    print(f"  [restart {restart+1}] early stop at it={it}, perfect fit.")
                break

        # Compare with global best
        if best_score < global_best_score:
            global_best_score = best_score
            global_best_trans = deepcopy(best_trans)
            global_best_acc = set(best_acc)

            if verbose:
                print(f"=== NEW GLOBAL BEST after restart {restart+1}: "
                      f"score={global_best_score} ===")

        # Optional: if you hit perfect score once, you can stop all restarts
        if early_stop_at_zero and global_best_score == 0:
            if verbose:
                print("Global perfect fit found, stopping all restarts.")
            break

    # Build the best automaton found
    best_auto = _dfa_from_repr(alphabet, global_best_trans, global_best_acc)

    if verbose:
        acc_pos, acc_neg, acc_ind, total_acc = compute_accuracies(
            best_auto, pos_samples, neg_samples, inductive_samples
        )
        print("Final best score:", global_best_score)
        print(f"Acc pos={acc_pos:.3f}, neg={acc_neg:.3f}, ind={acc_ind:.3f}, "
              f"total={total_acc:.3f}")

    return best_auto, global_best_score


# ==============================
# LocalSearchDFALearner
# ==============================

class LocalSearchDFALearner:
    """
    Local-search (simulated annealing) learner with the same interface as
    your SMT learner: solve_pos_ex / solve_neg_ex / solve_inductive_pair.

    It stores all counterexamples and (re-)runs simulated annealing when
    you ask for the current hypothesis.
    """

    def __init__(
        self,
        alphabet,
        n_states=4,
        # SA hyperparameters:
        steps=10_000,
        start_temp=5.0,
        end_temp=0.01,
        lambda_ind=1.0,
        n_restarts=5,
        early_stop_at_zero=True,
        seed=None,
        verbose=False,
    ):
        self.alphabet = list(alphabet)
        self.n_states = n_states

        # Sample sets
        self.pos = set()          # positive words
        self.neg = set()          # negative words
        self.inductive = set()    # pairs (u, v)

        # SA params
        self.steps = steps
        self.start_temp = start_temp
        self.end_temp = end_temp
        self.lambda_ind = lambda_ind
        self.n_restarts = n_restarts
        self.early_stop_at_zero = early_stop_at_zero
        self.seed = seed
        self.verbose = verbose

        # Current best hypothesis
        self.best_auto = None   # MatrixNFA
        self.best_score = None
        self._dirty = True      # needs re-learning

    # --- CEGIS-style API ---

    def solve_pos_ex(self, cex):
        """
        Add a positive counterexample (word that must be accepted).
        """
        self.pos.add(cex)
        self._dirty = True

    def solve_neg_ex(self, cex):
        """
        Add a negative counterexample (word that must be rejected).
        """
        self.neg.add(cex)
        self._dirty = True

    def solve_inductive_pair(self, cex):
        """
        Add an inductive counterexample pair (u, v) meaning:
        if u is accepted, v must also be accepted.
        """
        # cex is expected to be (u, v)
        self.inductive.add(tuple(cex))
        self._dirty = True

    # --- Learning & hypothesis access ---

    def _relearn(self):
        """
        (Re-)run simulated annealing using all accumulated samples.
        """
        if self.verbose:
            print("LocalSearchDFALearner: re-learning from samples")
            print("  #pos =", len(self.pos),
                  "#neg =", len(self.neg),
                  "#ind =", len(self.inductive))

        best_auto, best_score = simulated_annealing_learn_dfa(
            alphabet=self.alphabet,
            pos_samples=list(self.pos),
            neg_samples=list(self.neg),
            inductive_samples=list(self.inductive),
            n_states=self.n_states,
            steps=self.steps,
            start_temp=self.start_temp,
            end_temp=self.end_temp,
            lambda_ind=self.lambda_ind,
            seed=self.seed,
            verbose=self.verbose,
            n_restarts=self.n_restarts,
            early_stop_at_zero=self.early_stop_at_zero,
        )

        self.best_auto = best_auto
        self.best_score = best_score
        self._dirty = False

    def get_hypothesis(self):
        """
        Return the current hypothesis automaton (MatrixNFA).

        Triggers a new local-search run if new counterexamples were added
        since the last call.
        """
        if self._dirty or self.best_auto is None:
            self._relearn()
        return self.best_auto

    def get_score(self):
        """
        Return the last known score of the current hypothesis on the samples.
        """
        if self._dirty or self.best_auto is None:
            self._relearn()
        return self.best_score
    
class DynamicLSLearner:
    """
    A local-search based DFA learner that does NOT require knowing the number
    of states in advance.

    Strategy:
      - Start from n_states = initial_states (default 2)
      - Whenever learning fails (non-zero score), bump the number of states
        and retry.
      - Keeps all samples added through solve_pos_ex / solve_neg_ex /
        solve_inductive_pair.
    """

    def __init__(
        self,
        alphabet,
        initial_states=2,
        max_states=12,
        # LS parameters:
        steps=10_000,
        start_temp=5.0,
        end_temp=0.01,
        lambda_ind=1.0,
        n_restarts=5,
        early_stop_at_zero=True,
        seed=None,
        verbose=False,
    ):
        self.alphabet = list(alphabet)
        self.initial_states = initial_states
        self.max_states = max_states
        self.steps = steps
        self.start_temp = start_temp
        self.end_temp = end_temp
        self.lambda_ind = lambda_ind
        self.n_restarts = n_restarts
        self.early_stop_at_zero = early_stop_at_zero
        self.seed = seed
        self.verbose = verbose

        # Samples
        self.pos = set()
        self.neg = set()
        self.inductive = set()

        # Current hypothesis
        self.hyp = None
        self.hyp_score = None
        self._dirty = True

    # -----------------------------
    # Counterexample interfaces
    # -----------------------------
    def solve_pos_ex(self, w):
        self.pos.add(w)
        self._dirty = True

    def solve_neg_ex(self, w):
        self.neg.add(w)
        self._dirty = True

    def solve_inductive_pair(self, pair):
        self.inductive.add(pair)
        self._dirty = True

    # -----------------------------
    # Learning logic
    # -----------------------------
    def _relearn(self):
        """
        Try n_states = initial, initial+1, ..., max_states
        until one gets score == 0 or all exhausted.
        """
        if self.verbose:
            print("DynamicLSLearner: re-learning…")
            print(f"  samples: pos={len(self.pos)}, neg={len(self.neg)}, "
                  f"ind={len(self.inductive)}")

        for n in range(self.initial_states, self.max_states + 1):
            if self.verbose:
                print(f"  Trying with {n} states…")

            auto, score = simulated_annealing_learn_dfa(
                alphabet=self.alphabet,
                pos_samples=list(self.pos),
                neg_samples=list(self.neg),
                inductive_samples=list(self.inductive),
                n_states=n,
                steps=self.steps,
                start_temp=self.start_temp,
                end_temp=self.end_temp,
                lambda_ind=self.lambda_ind,
                seed=self.seed,
                verbose=self.verbose,
                n_restarts=self.n_restarts,
                early_stop_at_zero=self.early_stop_at_zero,
            )

            if self.verbose:
                print(f"    Score with {n} states = {score}")

            # Accept if perfect
            if score == 0:
                if self.verbose:
                    print(f"  Found perfect DFA with {n} states!")
                self.hyp = auto
                self.hyp_score = 0
                self._dirty = False
                return

            # Otherwise keep best seen so far
            if self.hyp is None or score < self.hyp_score:
                self.hyp = auto
                self.hyp_score = score

        # If no perfect found up to max_states
        if self.verbose:
            print("  WARNING: No perfect DFA found up to max_states.")
        self._dirty = False

    # -----------------------------
    # Public API
    # -----------------------------
    def get_hypothesis(self):
        if self._dirty:
            self._relearn()
        return self.hyp

    def get_score(self):
        if self._dirty:
            self._relearn()
        return self.hyp_score



def demo_ls_learner():
    alphabet = ['a', 'b']

    # Create a local-search learner with 4 states
    learner = LocalSearchDFALearner(
        alphabet=alphabet,
        n_states=4,
        steps=5000,
        start_temp=10.0,
        end_temp=0.01,
        lambda_ind=1.0,
        n_restarts=5,
        early_stop_at_zero=True,
        seed=42,
        verbose=True,     # print SA progress
    )

    # ---- Add some initial samples ----
    # Target language ~ "ends with b"
    # Positive examples:
    learner.solve_pos_ex("b")
    learner.solve_pos_ex("ab")
    learner.solve_pos_ex("aab")
    learner.solve_pos_ex("bab")

    # Negative examples:
    learner.solve_neg_ex("")
    learner.solve_neg_ex("a")
    learner.solve_neg_ex("aa")
    learner.solve_neg_ex("aba")

    # Inductive examples (optional):
    # If "ab" is accepted, "aab" should also be accepted
    learner.solve_inductive_pair(("ab", "aab"))

    # ---- Get hypothesis automaton ----
    auto = learner.get_hypothesis()
    print("Final LS score on samples:", learner.get_score())

    # ---- Test the learned DFA on some words ----
    def check(w):
        return auto.membership(list(w))

    test_words = ["", "a", "b", "ab", "bb", "aba", "bab", "aaab"]
    for w in test_words:
        print(f"{w!r} -> {check(w)}")

    # Optionally dump Graphviz for inspection
    auto.show_graphviz("ls_learned_ends_with_b")


if __name__ == "__main__":
    alphabet = ['a', 'b']
    learner = DynamicLSLearner(alphabet, verbose=True)

    # Target: strings ending in 'b'
    learner.solve_pos_ex("b")
    learner.solve_pos_ex("ab")
    learner.solve_neg_ex("a")
    learner.solve_neg_ex("aa")
    learner.solve_inductive_pair(("ab", "aab"))

    auto = learner.get_hypothesis()

    print("Final score:", learner.get_score())

    for w in ["", "a", "b", "ab", "aba", "bab"]:
        print(w, "=>", auto.membership(list(w)))

    auto.show_graphviz("dynamic_ls_learned")