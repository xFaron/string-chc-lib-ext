; w starts with 0
(declare-fun Acc (String) Bool)
; Init
(assert
  (forall ((X String))
    (=>
      (= X "0")
      (Acc X)
    )
  )
)


; Bad zone
(assert
  (forall ((X String) (A String))
    (=>
      (and
        (= X (str.++ "1" A))
        (str.in_re A (re.* (re.union (str.to_re "0") (str.to_re "1") (str.to_re "X"))))
        (Acc X)
      )
      false
    )
  )
)

(assert
  (forall ((X String) (Y String) (A String) (B String) (C String))
    (=>
        (and
          (Acc Y)
          (= Y (str.++ "0" A))
          (= X (str.++ Y "X"))
        (str.in_re A (re.* (re.union (str.to_re "0") (str.to_re "1") (str.to_re "X"))))
        )
      (Acc X)
    )
  )
)
 
(check-sat)
