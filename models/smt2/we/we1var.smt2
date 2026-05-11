(set-logic HORN)
; params_num: 1
; invs_num: 1
; monadic: True
; linear: True

(declare-fun Acc (String String) Bool)
; Init
(assert
  (forall ((L String) (R String) (X String) (Y String) (Z String))
    (=>
      (and
          (str.in_re X (re.++ (str.to_re "b") (re.* (re.union (str.to_re "a") (str.to_re "b")))))
          (str.in_re Y (re.++ (str.to_re "a") (re.* (re.union (str.to_re "a") (str.to_re "b")))))
          (str.in_re Z (re.++ (str.to_re "b") (re.* (re.union (str.to_re "a") (str.to_re "b")))))
          (= L (str.++ Z Y X))
          (= R (str.++ X X Z))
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
          (str.in_re A (re.union (str.to_re "a") (str.to_re "b")))
          (str.in_re X (re.* (re.union (str.to_re "a") (str.to_re "b"))))
          (str.in_re Y (re.* (re.union (str.to_re "a") (str.to_re "b"))))
          (= L1 X)
          (= R1 Y)
        )
      (Acc L1 R1)
    )
  )
)

(check-sat)
