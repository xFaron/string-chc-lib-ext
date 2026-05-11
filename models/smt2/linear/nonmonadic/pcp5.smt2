(set-logic HORN)
;g: 0101 h: 01
;g: 10    h: 1010

(declare-fun Acc (String String) Bool)
; Init
(assert
  (forall ((X String) (Y String))
    (=>
      (or 
        (and 
          (= X "T")
          (= Y "01"))
        (and 
          (= X "B")
          (= Y "10"))
      )
      (Acc X Y)
    )
  )
)


(assert
  (forall ((X String) (Y String))
    (=>
    (or 
      (and
        (= X "T")
        (= Y "")
        (Acc X Y)
      )
      (and
        (= X "B")
        (= Y "")
        (Acc X Y)
      ))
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
          (= (str.++ W "01") (str.++ "0101" W1))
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
          (= (str.++ W "01" W1) "0101")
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
          (= (str.++ W "1010") (str.++ "10" W1))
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
          (= (str.++ W "1010" W1) "10")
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
          (= (str.++ W "0101") (str.++ "01" W1))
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
          (= (str.++ W "0101" W1) "01")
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
          (= (str.++ W "10") (str.++ "1010" W1))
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
          (= (str.++ W "10" W1) "1010")
          (= X1 "B")
          (= Y1 W1)
        )
      (Acc X1 Y1)
    )
  )
)


(check-sat)
