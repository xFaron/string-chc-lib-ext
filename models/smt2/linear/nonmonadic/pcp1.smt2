(set-logic HORN)
; alp: {"alp1": ["1", "0", "p"], "alp2": ["0", "1", "p"]}
;g: 1111 h: 1
;g: 1    h: 1100
;g: 00    h: 11

(declare-fun Acc (String String) Bool)
; Init
(assert
  (forall ((X String) (Y String))
    (=>
      (or 
        (and 
          (= X "00")
          (= Y "11")
        )
        (and 
          (= X "1")
          (= Y "1100")
        )
        (and 
          (= X "1111")
          (= Y "1")
        )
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
        (= X Y)
        (Acc X Y)
      )
      false
    )
  )
)


; Transition
(assert
  (forall ((X1 String)  (X String) (Y1 String) (Y String) (W String) (W1 String))
    (=>
        (and
          (Acc X Y)
          (= X1 (str.++ X "1111"))
          (= Y1 (str.++ Y "1"))
        )
      (Acc X1 Y1)
    )
  )
)

(assert
  (forall ((X1 String)  (X String) (Y1 String) (Y String) (W String) (W1 String))
    (=>
        (and
          (Acc X Y)
          (= X1 (str.++ X "1"))
          (= Y1 (str.++ Y "1100"))
        )
      (Acc X1 Y1)
    )
  )
)

(assert
  (forall ((X1 String)  (X String) (Y1 String) (Y String) (W String) (W1 String))
    (=>
        (and
          (Acc X Y)
          (= X1 (str.++ X "00"))
          (= Y1 (str.++ Y "11"))
        )
      (Acc X1 Y1)
    )
  )
)
(check-sat)
