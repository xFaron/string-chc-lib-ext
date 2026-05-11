(set-logic HORN)
; params_num: 1
; invs_num: 1
; monadic: True
; linear: True

(declare-fun Acc (String String) Bool)
; Init
(assert
  (forall ((L String) (R String) (X1 String) (X2 String) (Z1 String) (Z2 String) (T1 String) (T2 String))
    (=>
      ; tn*
        (and
            (str.in_re X1 (re.* (re.union (str.to_re "a") (str.to_re "b") (str.to_re "c") (str.to_re "d") (str.to_re "e"))))
            (str.in_re X2 (re.* (re.union (str.to_re "a") (str.to_re "b") (str.to_re "c") (str.to_re "d") (str.to_re "e"))))
            (str.in_re Z1 (re.* (re.union (str.to_re "a") (str.to_re "b") (str.to_re "c") (str.to_re "d") (str.to_re "e"))))
            (str.in_re Z2 (re.* (re.union (str.to_re "a") (str.to_re "b") (str.to_re "c") (str.to_re "d") (str.to_re "e"))))
            (str.in_re T1 (re.* (re.union (str.to_re "a") (str.to_re "b") (str.to_re "c") (str.to_re "d") (str.to_re "e"))))
            (str.in_re T2 (re.* (re.union (str.to_re "a") (str.to_re "b") (str.to_re "c") (str.to_re "d") (str.to_re "e"))))
            (= L (str.++ "ab" Z1 T2 "cd" Z2 "abdc" X2 ))
            (= R (str.++ Z1 "ba" T2 Z2 "de" "b" X2 "dcba" X1))
        )
      (Acc L R)
    )
  )
)

; Bad zone
(assert
  (forall ((L String) (R String))
    (=>
      (and
        (= L "")
        (= R "")
        (Acc L R)
      )
      false
    )
  )
)

(assert
  (forall ((L String) (R String) (L1 String) (R1 String) (A String) (X String) (Y String))
    (=>
        (and
          (Acc L R)
          (= L (str.++ A X))
          (= R (str.++ A Y))
          (str.in_re A (re.union (str.to_re "a") (str.to_re "b") (str.to_re "c") (str.to_re "d") (str.to_re "e")))
          (str.in_re X (re.* (re.union (str.to_re "a") (str.to_re "b") (str.to_re "c") (str.to_re "d") (str.to_re "e"))))

          (str.in_re Y (re.* (re.union (str.to_re "a") (str.to_re "b") (str.to_re "c") (str.to_re "d") (str.to_re "e"))))
          (= L1 X)
          (= R1 Y)
        )
      (Acc L1 R1)
    )
  )
)

(check-sat)
