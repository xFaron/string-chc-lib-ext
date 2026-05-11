; There are at least two occurences of 1 between any two occurrences of 0.
(declare-fun Acc (String) Bool)
; Init
(assert
  (forall ((X String))
    (=>
      (= X "0")
      (Acc X)
    )
  )
)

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
        (str.in_re X (re.++ (re.* (re.union (str.to_re "0") (str.to_re "1"))) (str.to_re "010") (re.* (re.union (str.to_re "0") (str.to_re "1")))))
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
          (Acc Y)
          (= Y (str.++ A "0"))
          (= X (str.++ Y "1"))
        )
      (Acc X)
    )
  )
)

(assert
  (forall ((X String) (Y String) (A String))
    (=>
        (and
          (Acc Y)
          (= Y (str.++ A "01"))
          (= X (str.++ Y "1"))
        )
      (Acc X)
    )
  )
)

(assert
  (forall ((X String) (Y String) (A String))
    (=>
        (and
          (Acc Y)
          (= Y (str.++ A "011"))
          (= X (str.++ Y "0"))
        )
      (Acc X)
    )
  )
)

(assert
  (forall ((X String) (Y String) (A String))
    (=>
        (and
          (Acc Y)
          (= Y (str.++ A "011"))
          (= X (str.++ Y "1"))
          (str.in_re A (re.* (re.union (str.to_re "1") (str.to_re "0"))))
        )
      (Acc X)
    )
  )
)
 
(check-sat)
