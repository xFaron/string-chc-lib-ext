(set-logic HORN)
; params_num: 1
; invs_num: 1
; monadic: True
; linear: True

(declare-fun Acc (String) Bool)
; Init
(assert
  (forall ((EQ String) (X String) (Y String))
    (=>
      ; tn*
        (and
            (str.in_re X (re.union (str.to_re "a") (str.to_re "b")))
            (str.in_re Y (re.union (str.to_re "bab") (str.to_re "aba")))
            (= EQ (str.++ Y X "=" X Y))
        )
      (Acc EQ)
    )
  )
)

; Bad zone
(assert
  (forall ((EQ String))
    (=>
      (and
        (= EQ "=")
        (Acc EQ)
      )
      false
    )
  )
)

(assert
  (forall ((EQ String) (EQ1 String) (A String) (X String) (Y String))
    (=>
        (and
          (Acc EQ)
          (= EQ (str.++ A X "=" A Y))
          (str.in_re A (re.union (str.to_re "a") (str.to_re "b")))
          (str.in_re X (re.* (re.union (str.to_re "a") (str.to_re "b"))))
          (str.in_re Y (re.* (re.union (str.to_re "a") (str.to_re "b"))))
          (= EQ1 (str.++ X "=" Y))
        )
      (Acc EQ1)
    )
  )
)

(check-sat)
