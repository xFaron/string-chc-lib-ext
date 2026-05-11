; n is greater than or equal to 3, m is even
(declare-fun Acc (String) Bool)
; Init
(assert
  (forall ((X String))
    (=>
      (= X "000")
      (Acc X)
    )
  )
)

; Bad zone
(assert
  (forall ((X String) (A String))
    (=>
      (and
        (= X (str.++ "0" A))
        (str.in_re A (re.++ (re.+ (str.to_re "1")) (re.* (str.to_re "0")) (re.* (str.to_re "1"))))
        (Acc X)
      )
      false
    )
  )
)

; Bad zone
(assert
  (forall ((X String) (A String))
    (=>
      (and
        (= X (str.++ "00" A))
        (str.in_re A (re.++ (re.+ (str.to_re "1")) (re.* (str.to_re "0")) (re.* (str.to_re "1"))))
        (Acc X)
      )
      false
    )
  )
)

; Bad zone
(assert
  (forall ((X String) (A String))
    (=>
      (and
        (= X (str.++ "000" A))
        (not (str.in_re A (re.* (str.to_re "11"))))
        (Acc X)
      )
      false
    )
  )
)

(assert
  (forall ((X String) (A String))
    (=>
      (and
        (= X (str.++ "000" A))
        (not (str.in_re A (re.* (str.to_re "11"))))
        (Acc X)
      )
      false
    )
  )
)

(assert
  (forall ((X String) (A String))
    (=>
      (and
        (= X (str.++ "000" A))
        (str.in_re A (re.++ (re.* (str.to_re "1")) (str.to_re "0") (re.* (str.to_re "1"))))
        (Acc X)
      )
      false
    )
  )
)




(assert
  (forall ((X String) (Y String) (A String) (B String) (C String) (D String))
    (=>
        (and
          (Acc Y)
          (= Y (str.++ A B))
          (= X (str.++ A C B))
        (str.in_re A (re.* (str.to_re "0")))
        (str.in_re B (re.* (str.to_re "11")))
        (str.in_re C (re.+ (str.to_re "0")))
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
        (= Y (str.++ A B))
        (= X (str.++ A B C))
        (str.in_re A (re.* (str.to_re "0")))
        (str.in_re B (re.* (str.to_re "11")))
        (str.in_re C (re.+ (str.to_re "11")))
        )
      (Acc X)
    )
  )
)

 
(check-sat)
