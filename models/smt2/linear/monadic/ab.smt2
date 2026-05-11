(set-logic HORN) 
(declare-fun Acc (String) Bool)
; Init
(assert
  (forall ((X String))
    (=>
      (str.in_re X (str.to_re ""))
      (Acc X)
    )
  )
)

; Bad zone
(assert
  (forall ((X String))
    (=>
      (and
        (str.contains X "ab")
        (not (= (mod (str.len X) 2) 0))
        (Acc X)
      )
      false
    )
  )
)
 

(assert
  (forall ((X String) (Y String))
    (=>
        (and
          (Acc X)
          (= Y (str.++ "a" X "b"))
        )
      (Acc Y)
    )
  )
)

(check-sat)
