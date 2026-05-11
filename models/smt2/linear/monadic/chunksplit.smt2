(set-logic HORN)

(declare-fun Acc (String String) Bool)
; Init
(assert
  (forall ((X String) (Y String))
    (=>
      (and 
        (str.in_re X (re.* (re.union (str.to_re "a") (str.to_re "b"))))
        (= Y "")
      )
      (Acc X Y)
    )
  )
)

; Bad zone
(assert
  (forall ((X String) (Y String))
    (=>
      (and
        (not (str.in_re X (re.* (re.union (str.to_re "ac") (str.to_re "bc")))))
        (Acc X Y)
      )
      false
    )
  )
)

(assert
  (forall ((X String) (Y String) (X1 String) (Y1 String)  (B String))
    (=>
        (and
          (Acc X Y)
          (= X "a" B)
          (= X1 X)
          (= Y1 (str.++ Y "ac"))
          (str.in_re B  (re.* (re.union (str.to_re "a") (str.to_re "b") (str.to_re "c"))))
        )
      (Acc X1 Y1)
    )
  )
)

(assert
  (forall ((X String) (Y String) (X1 String) (Y1 String)  (B String))
    (=>
        (and
          (Acc X Y)
          (= X "b" B)
          (= X1 X)
          (= Y1 (str.++ Y "bc"))
          (str.in_re B  (re.* (re.union (str.to_re "a") (str.to_re "b") (str.to_re "c"))))
        )
      (Acc X1 Y1)
    )
  )
)
 
(check-sat)
