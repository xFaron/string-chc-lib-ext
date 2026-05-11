;every odd position of w is 1. Not done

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


; Bad zone
(assert
  (forall ((X String) (A String))
    (=>
      (and
        (str.in_re X (re.++ (re.union (str.to_re "0") (str.to_re "1") (str.to_re "X")) (re.* (str.to_re A))))
        (str.in_re A (re.+ (re.* (re.++ (str.to_re "1") (re.union (str.to_re "0") (str.to_re "1") (str.to_re "X"))))))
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
          (= Y A)
          (= X (str.++ Y B))
          (str.in_re A (re.* (re.++ (re.union (str.to_re "0") (str.to_re "1") (str.to_re "X")) (re.union (str.to_re "0") (str.to_re "1") (str.to_re "X")))))
          (= B "1")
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
          (= Y (str.++ A "X"))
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
          (= Y (str.++ A "0"))
          (= X (str.++ Y "1"))
          (str.in_re A (re.* (re.union (str.to_re "0") (str.to_re "1") (str.to_re "X"))))
        )
      (Acc X)
    )
  )
)


(check-sat)
