;w does not contain 100 as a substring
(declare-fun Acc (String) Bool)
; Init
(assert
  (forall ((X String))
    (=>
      (= X "1")
      (Acc X)
    )
  )
)

(assert
  (forall ((X String))
    (=>
      (= X "X")
      (Acc X)
    )
  )
)

(assert
  (forall ((X String))
    (=>
      (= X "0")
      (Acc X)
    )
  )
)


; Bad zone
(assert
  (forall ((X String) (A String) (B String))
    (=>
      (and
        (= X (str.++ A "100" B))
        (str.in_re A (re.* (re.union (str.to_re "0") (str.to_re "1") (str.to_re "X"))))
        (str.in_re B (re.* (re.union (str.to_re "0") (str.to_re "1") (str.to_re "X"))))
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
          (= X (str.++ Y "1" ))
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
          (= Y (str.++ A "10"))
          (= X (str.++ Y "1" ))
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
          (= Y (str.++ A "10"))
          (= X (str.++ Y "X" ))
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
          (= Y (str.++ A "0"))
          (= X (str.++ Y "X"))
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
          (= X (str.++ Y "0"))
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
          (= X (str.++ Y "1"))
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
          (= X (str.++ Y "X"))
          (str.in_re A (re.* (re.union (str.to_re "0") (str.to_re "1") (str.to_re "X"))))
        )
      (Acc X)
    )
  )
)
(check-sat)
