(set-logic HORN)
; params_num: 1
; invs_num: 1
; monadic: True
; linear: True
(declare-fun Inv (String) Bool)

; 2 is in the set, aka 010* in binary
(assert
  (forall ((X String))
    (=>
      (str.in_re X (re.++ (str.to_re "01") (re.* (str.to_re "0"))))
      (Inv X)
    )
  )
)

; If n is in the set then 2*n too
; So if (Inv X."0") then (Inv "0".X) we'll stay here on the length preserving side
(assert
  (forall ((X String) (Z String) (Y String))
    (=>
      (and 
        (Inv X)
        (= X (str.++ Z "0"))
        (= Y (str.++ "0" Z))
      )
      (Inv Y)
    )
  )
)

; If n is in the set then 2*n+1 should not be, namely if
; (Inv X."0") then not (Inv "1".X)
; TODO: to be continued (this is not in the framework)
(assert
  (forall ((X String) (Z String) (Y String))
    (=>
      (and 
        (Inv X)
        (= X (str.++ Z "0"))
        (= Y (str.++ "0" Z))
      )
      (Inv Y)
    )
  )
)
