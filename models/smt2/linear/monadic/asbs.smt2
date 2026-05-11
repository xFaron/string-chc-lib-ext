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
        (or 
        (str.in_re X (re.++ 
        (re.* (re.union (str.to_re "a") (str.to_re "b") (str.to_re ""))) 
        (str.to_re "ba")
        (re.* (re.union (str.to_re "a") (str.to_re "b") (str.to_re "")))))
        (= (mod (str.len X) 2) 1))  ; X has odd length

        (Acc X)

      )
      false
    )
  )
)

(assert
  (forall ((X String) (Y String) (A String))
    (=>
        (and
          (Acc X)
          (= X (str.++  A ))
          (= Y (str.++ "a" A "b"))
          (str.in_re A (re.* (re.union (str.to_re "a") (str.to_re "b") (str.to_re ""))))
        )
      (Acc Y)
    )
  )
)

(check-sat)
