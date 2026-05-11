(set-logic HORN)
; params_num: 1
; invs_num: 1
; monadic: True
; linear: True
(declare-fun Inv (String) Bool)

; Init
(assert
  (forall ((X String))
    (=>
      (= X "MI")
      (Inv X)
    )
  )
)

; Bad zone
(assert
  (forall ((X String))
    (=>
      (and
        (= X "MU")
        (Inv X)
      )
      false
    )
  )
)

; Transition
; xI -> xIU
(assert
    (forall ((X String) (Y String) (A String))
        (=>
            (and 
                (Inv Y)
                (= Y (str.++ A "I"))
                (= X (str.++ A "IU"))
            )
        (Inv X)
        )
    )
)

; Mx -> Mxx
(assert
    (forall ((X String) (Y String) (A String))
        (=>
            (and 
                (Inv Y)
                (= Y (str.++ "M" A))
                (= X (str.++ "M" A A))
            )
        (Inv X)
        )
    )
)

; xIIIy -> xUy
(assert
    (forall ((X String) (Y String) (A String) (B String))
        (=>
        (and 
            (Inv Y)
            (= Y (str.++ A "III" B))
            (= X (str.++ A "U" B))
        )
        (Inv X)
        )
    )
)

; xUUy -> xy
(assert
    (forall ((X String) (Y String) (A String) (B String))
        (=>
            (and 
                (Inv Y)
                (= Y (str.++  A "UU" B))
                (= X (str.++  A B)) 
            )
        (Inv X)
        )
    )
)

(check-sat)

 