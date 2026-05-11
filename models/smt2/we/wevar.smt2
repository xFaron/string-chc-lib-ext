(set-logic HORN)
(declare-fun Acc (String String String) Bool)
(assert
  (forall ((L String) (R String) (X String))
    (=>
        (and
            (str.in_re X (re.* re.allchar))
            (= L X)
            (= R (str.++ X "a"))
        )
      (Acc X L R)
    )
  )
)

(assert
  (forall ((L String) (R String) (X String))
    (=>
      
      (and 
        (= L R)
        (Acc X L R)
      )
      false
    )
  )
)

(assert
  (forall ((L String) (R String) (L1 String) (R1 String) (A String) (X String) (Y String))
    (=>
        (and
          (Acc X L R)
          (= Y (str.++ X "a"))
          (str.in_re X (re.* re.allchar))
          (= L1 Y)
          (= R1 (str.++ Y "a"))
        )
      (Acc Y L1 R1)
    )
  )
)

(check-sat)
