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
            (str.in_re X (re.* (str.to_re "a")))
            (str.in_re Y (re.* (str.to_re "a")))
            (str.in_re Z (re.* (str.to_re "a")))
            (= L (str.++ X Y Z X X))
            (= R (str.++ X Y X Z X))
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
      (or 
        (and 
            (= L "")
            (not (= R ""))
        )
        (and 
            (= R "")
            (not (= L ""))
        )
      )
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
          (str.in_re A (str.to_re "a"))
          (str.in_re X (re.* (str.to_re "a")))
          (str.in_re Y (re.* (str.to_re "a")))
          (= L1 X)
          (= R1 Y)
        )
      (Acc L1 R1)
    )
  )
)

(check-sat)
