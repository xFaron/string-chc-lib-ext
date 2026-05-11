(set-logic HORN)
(declare-fun Acc (String String) Bool)
(assert
  (forall ((L String) (R String) (X String))
    (=>
      ; tn*
        (and
            (str.in_re X (re.* re.allchar))
            (= L X)
            (= R (str.++ X "a"))
        )
      (Acc L R)
    )
  )
)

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
          (str.in_re A re.allchar)
          (str.in_re X (re.* re.allchar))
          (str.in_re Y (re.* re.allchar))
          (= L1 X)
          (= R1 Y)
        )
      (Acc L1 R1)
    )
  )
)

(check-sat)
