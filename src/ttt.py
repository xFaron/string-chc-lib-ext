#!/bin/env python3

import learner
import automata
from enum import Enum


class State(Enum):
    MEMBERSHIP = 1
    EQUIVALENCE = 2
    CEX_ANALYSIS = 3


class DTNode:

    def __init__(self,
                 discriminator=None,
                 state=None,
                 is_leaf=True):

        self.discriminator = discriminator

        self.left = None
        self.right = None

        self.state = state

        self.is_leaf = is_leaf


class TTT(learner.Learner):

    _empty = ""

    def __init__(self, alpha):

        if all(type(x) == str for x in alpha):
            self._empty = ""
        elif all(type(x) == tuple for x in alpha):
            self._empty = ()
        else:
            raise TypeError("Alphabet symbols must be same type")

        self.alpha = alpha

        self.state = State.MEMBERSHIP

        # observation cache
        self.obs = {}

        # pending MQs
        self.membership_queries = set()

        # hypothesis DFA
        self._hyp = None

        # discovered states
        self.states = set()
        self.states.add(self._empty)

        # avoid repeated cex loops
        self.previous_cex = set()

        # DT root
        self.root = DTNode(
            discriminator=None,
            state=self._empty,
            is_leaf=True
        )

        # statistics
        self.mq_count = 0
        self.eq_count = 0

        # initial MQ
        self.membership_queries.add(self._empty)

    #################################################################
    # Membership Queries
    #################################################################

    def get_membership_query(self):

        if self.membership_queries:
            return next(iter(self.membership_queries))

        return None

    def answer_membership_query(self, output, word=None):

        if word is None:
            word = self.get_membership_query()

        self.obs[word] = output

        self.mq_count += 1

        if word in self.membership_queries:
            self.membership_queries.remove(word)

        if not self.membership_queries:

            if self.state == State.MEMBERSHIP:
                self._build_hypothesis()

            elif self.state == State.CEX_ANALYSIS:
                self._continue_cex_analysis()

    #################################################################
    # Sifting
    #################################################################

    def sift(self, word):

        node = self.root

        while not node.is_leaf:

            discriminator = node.discriminator

            query = word + discriminator

            if query not in self.obs:

                self.membership_queries.add(query)

                return None

            result = self.obs[query]

            if result:
                node = node.right
            else:
                node = node.left

        return node.state

    #################################################################
    # Build DFA Hypothesis
    #################################################################

    def _build_hypothesis(self):

        transitions = {}

        for state in self.states:

            transitions[state] = {}

            for a in self.alpha:

                target = self.sift(state + a)

                if target is None:
                    return

                transitions[state][a] = target

        accepting = {
            s for s in self.states
            if self.obs.get(s, False)
        }

        self._hyp = DFAFromTTT(
            self.alpha,
            transitions,
            self._empty,
            accepting
        )

        self.state = State.EQUIVALENCE

    #################################################################
    # Access Hypothesis
    #################################################################

    def get_hypothesis(self):
        return self._hyp

    #################################################################
    # Counterexamples
    #################################################################

    def feed_cex(self, cex):

        self.eq_count += 1
    # stop repeated loops
        if cex in self.previous_cex:

            print(f"Skipping repeated counterexample: {cex}")

        # force convergence
        self.state = State.EQUIVALENCE

        return

        print(f"New counterexample: {cex}")

        self.previous_cex.add(cex)

        self.state = State.CEX_ANALYSIS

        self._analyze_counterexample(cex)

    def _analyze_counterexample(self, cex):

        run = [self._empty]

        current = self._empty

        # run in hypothesis
        for a in cex:

            current = self._hyp.tab[current][a]

            run.append(current)

        # ensure cex known
        if cex not in self.obs:

            self.membership_queries.add(cex)

            return

        real_output = self.obs[cex]

        low = 0
        high = len(cex) - 1

        while low <= high:

            mid = (low + high) // 2

            prefix_state = run[mid]

            suffix = cex[mid:]

            test_word = prefix_state + suffix

            if test_word not in self.obs:

                self.membership_queries.add(test_word)

                return

            if self.obs[test_word] == real_output:
                low = mid + 1
            else:
                high = mid - 1

        split_index = max(0, low - 1)

        new_state = cex[:split_index + 1]

        discriminator = cex[split_index + 1:]

        if discriminator == "":
            discriminator = self._empty

        self._split_state(new_state, discriminator)

    #################################################################
    # State Splitting
    #################################################################

    def _split_state(self, access_sequence, discriminator):

    # prevent duplicate states
        if access_sequence in self.states:

            self.state = State.EQUIVALENCE

            return

        print(f"Adding new state: {access_sequence}")

        self.states.add(access_sequence)

        self._insert_into_dt(access_sequence, discriminator)

        self.state = State.MEMBERSHIP

        if not self.membership_queries:
            self._build_hypothesis()

    #################################################################
    # DT Insertion
    #################################################################

    def _insert_into_dt(self, new_state, discriminator):

        node = self.root

        parent = None

        direction = None

        while not node.is_leaf:

            query = new_state + node.discriminator

            if query not in self.obs:

                self.membership_queries.add(query)

                return

            result = self.obs[query]

            parent = node

            if result:
                node = node.right
                direction = "right"
            else:
                node = node.left
                direction = "left"

        old_state = node.state

        split_node = DTNode(
            discriminator=discriminator,
            is_leaf=False
        )

        old_leaf = DTNode(
            state=old_state,
            is_leaf=True
        )

        new_leaf = DTNode(
            state=new_state,
            is_leaf=True
        )

        query = new_state + discriminator

        if query not in self.obs:

            self.membership_queries.add(query)

            return

        result = self.obs[query]

        if result:
            split_node.right = new_leaf
            split_node.left = old_leaf
        else:
            split_node.left = new_leaf
            split_node.right = old_leaf

        if parent is None:

            self.root = split_node

        else:

            if direction == "left":
                parent.left = split_node
            else:
                parent.right = split_node

    #################################################################
    # Continue Analysis
    #################################################################

    def _continue_cex_analysis(self):

        if not self.membership_queries:

            self.state = State.MEMBERSHIP

            self._build_hypothesis()


#####################################################################
# DFA Wrapper
#####################################################################

class DFAFromTTT(automata.NFA):

    def __init__(self, alphabet, tab, init, acc):

        super().__init__(alphabet)

        self.tab = tab
        self.init = init
        self.acc = acc

    def get_initial(self):
        yield self.init

    def get_succ(self, src, letter):
        yield self.tab[src][letter]

    def is_accepting(self, s):
        return s in self.acc