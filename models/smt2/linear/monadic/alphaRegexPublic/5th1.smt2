; 5th num from right end is 1
(declare-fun Acc (String) Bool)
; Init
(assert
  (forall ((X String))
    (=>
      (= X "1XXXX")
      (Acc X)
    )
  )
)


; Bad zone
(assert
  (forall ((X String) (A String))
    (=>
    (not 
      (and
        (= X (str.++ A "1XXXX"))
        (str.in_re A (re.* (re.union (str.to_re "0") (str.to_re "1") (str.to_re "X"))))
        (Acc X)
      )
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
          (= Y (str.++ A "1XXXX"))
          (= X (str.++ B Y))
          (str.in_re B (re.union (str.to_re "0") (str.to_re "1") (str.to_re "X")))
          (str.in_re A (re.* (re.union (str.to_re "0") (str.to_re "1") (str.to_re "X"))))
        )
      (Acc X)
    )
  )
)
 
(check-sat)
