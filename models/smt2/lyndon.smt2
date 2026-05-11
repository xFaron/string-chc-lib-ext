(set-logic HORN)

(declare-fun Acc (String) Bool)
; Init
(assert
  (forall ((W String) (X String))
    (=>
        (or
            (= W "0")
            (= W "1")
        )
      (Acc W)
    )
  )
)


; theorem 9 combwo.pdf
(assert
  (forall ((W String) (V String) (A String))
    (=>
      (and
        (Acc W)
        (= W (str.++ A V))
        (str.in_re A (re.+ (re.union (str.to_re "0") (str.to_re "1"))))
        (str.in_re V (re.+ (re.union (str.to_re "0") (str.to_re "1"))))
        (not             
            (str.< W V)
        )
      ) 
      false
    )
  )
)
  


(assert
  (forall ((W String) (V String) (U1 String) (U2 String) (P String))
    (=>
        (and
          (Acc W)
          (= V (str.++ "0" W))
          (str.< "0" W)
        )
      (Acc V)
    )
  )
)

(assert
  (forall ((W String) (V String) (U1 String) (U2 String) (P String))
    (=>
        (and
          (Acc W)
          (= V (str.++ "1" W))
          (str.< "1" W)
        )
      (Acc V)
    )
  )
)

 

(check-sat)
