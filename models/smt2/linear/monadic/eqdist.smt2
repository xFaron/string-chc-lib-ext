(set-logic HORN)
; params_num: 1
; invs_num: 1
; monadic: True
; linear: True
; a red (resp blue) token starts from the left (resp right) side of the ring
; the tokens can cross each other only at distance zero
; this is possible only if an odd number of empty spaces is available
; This valid inductive invariant is regular, but it is not the minimal one,
; which is post*(rnn*b) with all tokens at odd distance but under the constraint
; that the same number of empty places are left of r, and right of b. This
; set is not regular. Similarly, the greatest inductive invariant is not
; regular.
(declare-fun Acc (String) Bool)
; Init
(assert
  (forall ((X String))
    (=>
      ; rn(nn)*b
      (str.in_re X (re.++ (str.to_re "rn") (re.* (str.to_re "nn")) (str.to_re "b")))
      (Acc X)
    )
  )
)

; Bad zone
(assert
  (forall ((X String))
    (=>
      (and
        ; bn*r
        (str.in_re X (re.++ (str.to_re "bn") (re.* (str.to_re "n")) (str.to_re "r")))
        (Acc X)
      )
      false
    )
  )
)

; Transition one step
; if X = ArnBnbC for some A, B, C
; then Y = AnrBbnC is also accessible
(assert
  (forall ((X String) (Y String) (A String) (B String) (C String))
    (=>
        (and
          (Acc X)
          (= X (str.++ A "rn" B "nb" C))
          (= Y (str.++ A "nr" B "bn" C))
          (str.in_re A (re.* (str.to_re "n")))
          (str.in_re B (re.* (str.to_re "n")))
          (str.in_re C (re.* (str.to_re "n")))
        )
      (Acc Y)
    )
  )
)

; Transition one step bis
(assert
  (forall ((X String) (Y String) (A String) (B String) (C String))
    (=>
        (and
          (Acc X)
          (= X (str.++ A "nb" B "rn" C))
          (= Y (str.++ A "bn" B "nr" C))
          (str.in_re A (re.* (str.to_re "n")))
          (str.in_re B (re.* (str.to_re "n")))
          (str.in_re C (re.* (str.to_re "n")))
        )
      (Acc Y)
    )
  )
)

; Transition with a swap
; if X = ArbB for some A and B is accessible, then
;    Y = AbrB is also accessible
(assert
  (forall ((X String) (Y String) (A String) (B String))
    (=>
        (and
          (Acc X)
          (= X (str.++ A "rb" B))
          (= Y (str.++ A "br" B))
          (str.in_re A (re.* (str.to_re "n")))
          (str.in_re B (re.* (str.to_re "n")))
        )
      (Acc Y)
    )
  )
)

(check-sat)
