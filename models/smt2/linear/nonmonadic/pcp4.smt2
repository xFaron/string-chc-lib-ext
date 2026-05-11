(set-logic HORN)
; alp: {"alp1": ["T", "B", "p"], "alp2": ["0", "1", "p"]}
; params_num: 2
; invs_num: 1
; monadic: False
; linear: True

(declare-fun Acc (String String) Bool)
; Init
(assert
  (forall ((X String) (Y String))
    (=>
      (and 
        (= X "T")
        (= Y "0"))
      (Acc X Y)
    )
  )
)

(assert
  (forall ((X String) (Y String))
    (=>
      (and 
        (= X "B")
        (= Y "0"))
      (Acc X Y)
    )
  )
)
  
; Bad zone
(assert
  (forall ((X String) (Y String))
    (=>
      (and
             ; n*tn*
        (= X "T")
        (= Y "")
        (Acc X Y)
      )
      false
    )
  )
)

; Transition
; bottom w with (bottom, w')
(assert
  (forall ((X1 String) (Y1 String) (X String) (Y String) (W String) (W1 String))
    (=>
        (and
          (Acc X Y)
          (= X "B")
          (= Y W)
          (= (str.++ W "100") (str.++ "10" W1))
          (= X1 "B")
          (= Y1 W1)
        )
      (Acc X1 Y1)
    )
  )
)

(assert
  (forall ((X1 String) (Y1 String) (X String) (Y String) (W String) (W1 String))
    (=>
        (and
          (Acc X Y)
          (= X "B")
          (= Y W)
          (= (str.++ W "100" W1) "10")
          (= X1 "T")
          (= Y1 W1)
        )
      (Acc X1 Y1)
    )
  )
)

(assert
  (forall ((X1 String) (Y1 String) (X String) (Y String) (W String) (W1 String))
    (=>
        (and
          (Acc X Y)
          (= X "B")
          (= Y W)
          (= (str.++ W "10") (str.++ "100" W1))
          (= X1 "B")
          (= Y1 W1)
        )
      (Acc X1 Y1)
    )
  )
)

(assert
  (forall ((X1 String) (Y1 String) (X String) (Y String) (W String) (W1 String))
    (=>
        (and
          (Acc X Y)
          (= X "B")
          (= Y W)
          (= (str.++ W "10" W1) "100")
          (= X1 "T")
          (= Y1 W1)
        )
      (Acc X1 Y1)
    )
  )
)

(assert
  (forall ((X1 String) (Y1 String) (X String) (Y String) (W String) (W1 String))
    (=>
        (and
          (Acc X Y)
          (= X "T")
          (= Y W)
          (= (str.++ W "100") (str.++ "10" W1))
          (= X1 "T")
          (= Y1 W1)
        )
      (Acc X1 Y1)
    )
  )
)

(assert
  (forall ((X1 String) (Y1 String) (X String) (Y String) (W String) (W1 String))
    (=>
        (and
          (Acc X Y)
          (= X "T")
          (= Y W)
          (= (str.++ W "100" W1) "10")
          (= X1 "B")
          (= Y1 W1)
        )
      (Acc X1 Y1)
    )
  )
)

(assert
  (forall ((X1 String) (Y1 String) (X String) (Y String) (W String) (W1 String))
    (=>
        (and
          (Acc X Y)
          (= X "T")
          (= Y W)
          (= (str.++ W "10") (str.++ "100" W1))
          (= X1 "T")
          (= Y1 W1)
        )
      (Acc X1 Y1)
    )
  )
)

(assert
  (forall ((X1 String) (Y1 String) (X String) (Y String) (W String) (W1 String))
    (=>
        (and
          (Acc X Y)
          (= X "T")
          (= Y W)
          (= (str.++ W "10" W1) "100")
          (= X1 "B")
          (= Y1 W1)
        )
      (Acc X1 Y1)
    )
  )
)


(check-sat)
