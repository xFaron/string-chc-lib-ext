; w is any string except 0 and 1
(declare-fun Acc (String) Bool)
; Init
(assert
  (forall ((X String))
    (=>
      (= X "")
      (Acc X)
    )
  )
)

; Bad zone
(assert
  (forall ((X String) (A String))
    (=>
      (and
        (= X "1")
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
        (= X "0")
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
          (= X (str.++ Y "X"))
        )
      (Acc X)
    )
  )
)

 
(check-sat)
