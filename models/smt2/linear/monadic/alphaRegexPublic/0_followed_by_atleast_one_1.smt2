; each 0 in w is followed by at least one 1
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
        (= X (str.++ A "0"))
        (str.in_re A (re.* (re.union (str.to_re "0") (str.to_re "1"))))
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
          (= Y (str.++ A "0" "1" B))
          (= X (str.++ A "0" "1" C B))
        (str.in_re A (re.* (re.union (str.to_re "0") (str.to_re "1"))))
        (str.in_re B (re.* (re.union (str.to_re "0") (str.to_re "1"))))
        (str.in_re C (re.++ (str.to_re "0") (re.+ (str.to_re "1"))))
        )
      (Acc X)
    )
  )
)
 
(check-sat)
