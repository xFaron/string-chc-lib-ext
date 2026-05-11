;does not end with 01
(declare-fun Acc (String) Bool)
; Init
(assert
  (forall ((X String))
    (=>
      (= X "")
      (Acc X)
    )
  )
)


; Bad zone
(assert
  (forall ((X String) (A String))
    (=>
      (and
        (= X (str.++ A "01"))
        (str.in_re A (re.* (re.union (str.to_re "0") (str.to_re "1") (str.to_re "X"))))
        (Acc X)
      )
      false
    )
  )
)

(assert
  (forall ((X String) (Y String) (A String) (B String) (C String))
    (=>
        (and
          (Acc Y)
          (= Y (str.++ A "0"))
          (= X (str.++ Y B))
          (str.in_re B (re.union (str.to_re "0") (str.to_re "X")))
          (str.in_re A (re.* (re.union (str.to_re "0") (str.to_re "1") (str.to_re "X"))))
        )
      (Acc X)
    )
  )
)

(assert
  (forall ((X String) (Y String) (A String) (B String) (C String))
    (=>
        (and
          (Acc Y)
          (= Y (str.++ A "1"))
          (= X (str.++ Y B))
          (str.in_re B (re.union (str.to_re "0") (str.to_re "X") (str.to_re "1")))
          (str.in_re A (re.* (re.union (str.to_re "0") (str.to_re "1") (str.to_re "X"))))
        )
      (Acc X)
    )
  )
)

(assert
  (forall ((X String) (Y String) (A String) (B String))
    (=>
        (and
          (Acc Y)
          (= Y (str.++ A "X"))
          (= X (str.++ Y B))
          (str.in_re B (re.union (str.to_re "0") (str.to_re "X") (str.to_re "1")))
          (str.in_re A (re.* (re.union (str.to_re "0") (str.to_re "1") (str.to_re "X"))))
        )
      (Acc X)
    )
  )
)
 
(check-sat)
