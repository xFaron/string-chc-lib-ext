; n is greater than or equal to 3, m is even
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

(assert
  (forall ((X String))
    (=>
      (= X "1a")
      (Acc X)
    )
  )
)

; Bad zone
(assert
  (forall ((X String) (A String))
    (=>
      (and
        (= X (str.++ "0" A))
        (str.in_re A (re.++ (str.to_re "a") (re.* (str.to_re "aa"))))
        (Acc X)
      )
      false
    )
  )
)

(assert
  (forall ((X String) (A String))
    (=>
      (and
        (= X (str.++ "1" A))
        (str.in_re A (re.* (str.to_re "aa")))
        (Acc X)
      )
      false
    )
  )
)





(assert
  (forall ((X String) (Y String) (A String))
    (=>
        (and
          (Acc Y)
          (= X (str.++ Y "aa"))
        )
      (Acc X)
    )
  )
)
 
(check-sat)
