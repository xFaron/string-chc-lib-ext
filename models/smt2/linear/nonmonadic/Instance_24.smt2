; Instance 24
(set-logic HORN)
; alp: {"alp1": ["T", "B", "p"], "alp2": ["0", "1", "p"]}
; params_num: 2
; invs_num: 1
; monadic: False
; linear: True
; Declare the Acc predicate
(declare-fun Acc (String String) Bool)

; Here we show each (g_i, h_i) as a comment and add them to the initial states.
; g: 1101, h: 1
; g: 1, h: 10
; g: 0, h: 1011

; A possible way to assert that all these pairs are initial states for Acc:
(assert
  (forall ((X String) (Y String))
    (=>
      (or 
        (and (= X "T") (= Y "101")) 
        (and (= X "B") (= Y "0")))
      (Acc X Y)
    )
  )
)


;bad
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
                 
(assert
    (forall ((X1 String) (Y1 String) (X String) (Y String) (W String) (W1 String))
        (=>
            (and
                (Acc X Y)
                (= X "B")
                (= Y W)
                (= (str.++ W "1011") (str.++ "0" W1))
                (str.in_re W (re.* (re.union (str.to_re "0") (str.to_re "1"))))
                (str.in_re W1 (re.* (re.union (str.to_re "0") (str.to_re "1"))))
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
                (= (str.++ W "1011" W1) "0")
                (str.in_re W (re.* (re.union (str.to_re "0") (str.to_re "1"))))
                (str.in_re W1 (re.* (re.union (str.to_re "0") (str.to_re "1"))))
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
          (= (str.++ W "0") (str.++ "1011" W1))
          (str.in_re W (re.* (re.union (str.to_re "0") (str.to_re "1"))))
          (str.in_re W1 (re.* (re.union (str.to_re "0") (str.to_re "1"))))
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
          (= (str.++ W "0" W1) (str.++ "1011"))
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