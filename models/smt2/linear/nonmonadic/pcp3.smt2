(set-logic HORN)
; alp: {"alp1": ["T", "B", "p"], "alp2": ["0", "1", "p"]}
; params_num: 2
; invs_num: 1
; monadic: False
; linear: True
;g: 100 h: 1
;g: 0    h: 100
;g: 1    h: 00
; X = T means top
; X = B means bottom

(declare-fun Acc (String String) Bool)
; Init
(assert
  (forall ((X String) (Y String))
    (=>
      (and 
        (= X "T")
        (= Y "00"))
      (Acc X Y)
    )
  )
)

; Bad zone
(assert
  (forall ((X String) (Y String))
    (=>
      (and
        (= X "T")
        (= Y "")
        (Acc X Y)
      )
      false
    )
  )
)

; Bad zone
(assert
  (forall ((X String) (Y String))
    (=>
    
      (and
        (= X "B")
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
  (forall ((X1 String)  (X String) (Y1 String) (Y String) (W String) (W1 String))
    (=>
        (and
          (Acc X Y)
          (= X "B")
          (= Y W)
          (= (str.++ W "1") (str.++ "100" W1))
          (str.in_re W (re.* (re.union (str.to_re "0") (str.to_re "1"))))
          (str.in_re W1 (re.* (re.union (str.to_re "0") (str.to_re "1"))))
          (= X1 "B")
          (= Y1 W1)
        )
      (Acc X1 Y1)
    )
  )
)

; Transition
; bottom w with (bottom, w')
(assert
  (forall ((X1 String)  (X String) (Y1 String) (Y String) (W String) (W1 String))
    (=>
        (and
          (Acc X Y)
          (= X "B")
          (= Y W)
          (= (str.++ W "100") (str.++ "0" W1))
          (str.in_re W (re.* (re.union (str.to_re "0") (str.to_re "1"))))
          (str.in_re W1 (re.* (re.union (str.to_re "0") (str.to_re "1"))))
          (= X1 "B")
          (= Y1 W1)
        )
      (Acc X1 Y1)
    )
  )
)



; Transition
; bottom w with (bottom, w')
(assert
  (forall ((X1 String)  (X String) (Y1 String) (Y String) (W String) (W1 String))
    (=>
        (and
          (Acc X Y)
          (= X "B")
          (= Y W)
          (= (str.++ W "00") (str.++ "1" W1))
          (str.in_re W (re.* (re.union (str.to_re "0") (str.to_re "1"))))
          (str.in_re W1 (re.* (re.union (str.to_re "0") (str.to_re "1"))))
          (= X1 "B")
          (= Y1 W1)
        )
      (Acc X1 Y1)
    )
  )
)
 

; Transition
; bottom w with (top, w')
(assert
  (forall ((X1 String)  (X String) (Y1 String) (Y String) (W String) (W1 String))
    (=>
        (and
          (Acc X Y)
          (= X "B")
          (= Y W)
          (= (str.++ W "1" W1) "100")
          (str.in_re W (re.* (re.union (str.to_re "0") (str.to_re "1"))))
          (str.in_re W1 (re.* (re.union (str.to_re "0") (str.to_re "1"))))
          (= X1 "T")
          (= Y1 W1)
        )
      (Acc X1 Y1)
    )
  )
)

; Transition
; bottom w with (top, w')
(assert
  (forall ((X1 String)  (X String) (Y1 String) (Y String) (W String) (W1 String))
    (=>
        (and
          (Acc X Y)
          (= X "B")
          (= Y W)
          (= (str.++ W "100" W1)  "0")
          (str.in_re W (re.* (re.union (str.to_re "0") (str.to_re "1"))))
          (str.in_re W1 (re.* (re.union (str.to_re "0") (str.to_re "1"))))
          (= X1 "T")
          (= Y1 W1)
        )
      (Acc X1 Y1)
    )
  )
)


; Transition
; top w with (top, w')
(assert
  (forall ((X1 String)  (X String) (Y1 String) (Y String) (W String) (W1 String))
    (=>
        (and
          (Acc X Y)
          (= X "B")
          (= Y W)
          (= (str.++ W "00") (str.++ "1" W1))
          (str.in_re W (re.* (re.union (str.to_re "0") (str.to_re "1"))))
          (str.in_re W1 (re.* (re.union (str.to_re "0") (str.to_re "1"))))
          (= X1 "T")
          (= Y1 W1)
        )
      (Acc X1 Y1)
    )
  )
)

; Transition
; top w with (top, w')
(assert
  (forall ((X1 String)  (X String) (Y1 String) (Y String) (W String) (W1 String))
    (=>
        (and
          (Acc X Y)
          (= X "T")
          (= Y W)
          (= (str.++ W "100") (str.++ "1" W1))
          (str.in_re W (re.* (re.union (str.to_re "0") (str.to_re "1"))))
          (str.in_re W1 (re.* (re.union (str.to_re "0") (str.to_re "1"))))
          (= X1 "T")
          (= Y1 W1)
        )
      (Acc X1 Y1)
    )
  )
)

; Transition
; top w with (top, w')
(assert
  (forall ((X1 String)  (X String) (Y1 String) (Y String) (W String) (W1 String))
    (=>
        (and
          (Acc X Y)
          (= X "T")
          (= Y W)
          (= (str.++ W "0") (str.++ "10" W1))
          (str.in_re W (re.* (re.union (str.to_re "0") (str.to_re "1"))))
          (str.in_re W1 (re.* (re.union (str.to_re "0") (str.to_re "1"))))
          (= X1 "T")
          (= Y1 W1)
        )
      (Acc X1 Y1)
    )
  )
)


; Transition
; top w with (top, w')
(assert
  (forall ((X1 String)  (X String) (Y1 String) (Y String) (W String) (W1 String))
    (=>
        (and
          (Acc X Y)
          (= X "T")
          (= Y W)
          (= (str.++ W "1") (str.++ "00" W1))
          (str.in_re W (re.* (re.union (str.to_re "0") (str.to_re "1"))))
          (str.in_re W1 (re.* (re.union (str.to_re "0") (str.to_re "1"))))
          (= X1 "T")
          (= Y1 W1)

        )
      (Acc X1 Y1)
    )
  )
)

; Transition
; top w with (top, w')
(assert
  (forall ((X1 String)  (X String) (Y1 String) (Y String) (W String) (W1 String))
    (=>
        (and
          (Acc X Y)
          (= X "T")
          (= Y W)
          (= (str.++ W "100" W1) "1")
          (str.in_re W (re.* (re.union (str.to_re "0") (str.to_re "1"))))
          (str.in_re W1 (re.* (re.union (str.to_re "0") (str.to_re "1"))))
          (= X1 "B")
          (= Y1 W1)
        )
      (Acc X1 Y1)
    )
  )
)

; Transition
; top w with (top, w')
(assert
  (forall ((X1 String)  (X String) (Y1 String) (Y String) (W String) (W1 String))
    (=>
        (and
          (Acc X Y)
          (= X "T")
          (= Y W)
          (= (str.++ W "0" W1) "100")
          (str.in_re W (re.* (re.union (str.to_re "0") (str.to_re "1"))))
          (str.in_re W1 (re.* (re.union (str.to_re "0") (str.to_re "1"))))
          (= X1 "B")
          (= Y1 W1)
        )
      (Acc X1 Y1)
    )
  )
)

; Transition
; top w with (top, w')
(assert
  (forall ((X1 String)  (X String) (Y1 String) (Y String) (W String) (W1 String))
    (=>
        (and
          (Acc X Y)
          (= X "T")
          (= Y W)
          (= (str.++ W "1" W1) "00")
          (str.in_re W (re.* (re.union (str.to_re "0") (str.to_re "1"))))
          (str.in_re W1 (re.* (re.union (str.to_re "0") (str.to_re "1"))))
          (= X1 "B")
          (= Y1 W1)

        )
      (Acc X1 Y1)
    )
  )
)


(check-sat)
