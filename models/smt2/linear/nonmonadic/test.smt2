(set-logic HORN)
; alp: {"alp1": ["1", "0", "p"], "alp2": ["0", "1", "p"]}
; params_num: 2
; invs_num: 1
; monadic: False
; linear: True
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
          (= X "100")
          (= Y "1")
        )
        (and 
          (= X "1")
          (= Y "00")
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
  (forall ((X1 String)  (X String) (Y1 String) (Y String))
    (=>
        (and
          (Acc X Y)
          (= X1 (str.++ X "100"))
          (= Y1 (str.++ Y "1"))
        )
      (Acc X1 Y1)
    )
  )
)

(assert
  (forall ((X1 String)  (X String) (Y1 String) (Y String))
    (=>
        (and
          (Acc X Y)
          (= X1 (str.++ X "1"))
          (= Y1 (str.++ Y "00"))
        )
      (Acc X1 Y1)
    )
  )
)
 
(check-sat)
