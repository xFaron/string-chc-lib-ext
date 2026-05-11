(set-logic HORN)
; alp: {"alp1": ["T", "B", "p"], "alp2": ["0", "1", "p"]}
; params_num: 2
; invs_num: 1
; monadic: False
; linear: True
;g: 0101 h: 01
;g: 10    h: 1010

; X = T means top
; X = B means bottom
(declare-fun Acc (String String) Bool)
; Init
(assert
  (forall ((X String) (Y String))
    (=>
      (or 
        (and 
          (= X "0101")
          (= Y "01"))
        (and 
          (= X "10")
          (= Y "1010"))
      )
      (Acc X Y)
    )
  )
)


(assert
  (forall ((X String) (Y String) (A String))
    (=>
      (and
        (= X A)
        (= Y A)
        (str.in_re A (re.* (re.union (str.to_re "1") (str.to_re "0"))))
        (Acc X Y)
      )
      false
    )
  )
)
(assert
  (forall ((X1 String)  (X String) (Y1 String) (Y String))
    (=>
        (and
          (Acc X Y)
          (= X1 (str.++ X "0101"))
          (= Y1 (str.++ Y "01"))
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
          (= X1 (str.++ X "10"))
          (= Y1 (str.++ Y "1010"))
        )
      (Acc X1 Y1)
    )
  )
)

(check-sat)
