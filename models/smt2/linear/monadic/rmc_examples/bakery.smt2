(set-logic HORN)
; params_num: 1
; invs_num: 1
; monadic: True
; linear: True
(declare-fun Acc (String) Bool)

(assert
  (forall ((X String))
    (=>
      (str.in_re X (let ((a!1 (re.union (str.to_re "")                     (re.++ (str.to_re "A") (re.* (str.to_re "A"))))))  (re.++ (re.++ (str.to_re "A") (str.to_re "A"))         (re.++ (re.* (str.to_re "A")) a!1))))
      (Acc X)
    )
  )
)



(assert
  (forall ((X String))
    (=>
      (and
      (str.in_re X (let ((a!1 (re.++ (re.* (re.union (str.to_re "W") (str.to_re "A")))                  (str.to_re "C")))      (a!4 (re.* (re.union (re.union (str.to_re "W") (str.to_re "A"))                           (str.to_re "C")))))(let ((a!2 (re.union (str.to_re "C")                     (re.++ (re.union (str.to_re "W") (str.to_re "A")) a!1)))      (a!5 (re.++ (re.union (re.union (str.to_re "W") (str.to_re "A"))                            (str.to_re "C"))                  a!4)))(let ((a!3 (re.++ (re.* (re.union (str.to_re "W") (str.to_re "A"))) a!2)))  (re.++ (re.++ a!3 a!3) (re.++ a!4 (re.union (str.to_re "") a!5)))))))
        (Acc X)
      )
      false
    )
  )
)



(assert
  (forall ((X String) (Y String) (reg0 String))
    (=>
        (and
          (Acc X)
          (= X (str.++ "" "A" reg0))
          (= Y (str.++ "" "C" reg0))
          (str.in_re reg0 (re.* (str.to_re "A")))
        )
      (Acc Y)
    )
  )
)
(assert
  (forall ((X String) (Y String) (reg0 String) (reg1 String) (reg2 String))
    (=>
        (and
          (Acc X)
          (= X (str.++ "" reg0 "C" reg1 "A" reg2))
          (= Y (str.++ "" reg0 "C" reg1 "W" reg2))
          (str.in_re reg0 (re.* (str.to_re "A")))
          (str.in_re reg1 (re.* (str.to_re "W")))
          (str.in_re reg2 (re.* (str.to_re "A")))
        )
      (Acc Y)
    )
  )
)
(assert
  (forall ((X String) (Y String) (reg0 String) (reg1 String))
    (=>
        (and
          (Acc X)
          (= X (str.++ "" reg0 "C" reg1))
          (= Y (str.++ "" reg0 "A" reg1))
          (str.in_re reg0 (re.* (str.to_re "A")))
          (str.in_re reg1 (re.* (re.union (str.to_re "A") (str.to_re "W") (str.to_re "C"))))
        )
      (Acc Y)
    )
  )
)
(assert
  (forall ((X String) (Y String) (reg0 String) (reg1 String))
    (=>
        (and
          (Acc X)
          (= X (str.++ "" reg0 "W" reg1))
          (= Y (str.++ "" reg0 "C" reg1))
          (str.in_re reg0 (re.* (str.to_re "A")))
          (str.in_re reg1 (re.* (re.union (str.to_re "A") (str.to_re "W") (str.to_re "C"))))
        )
      (Acc Y)
    )
  )
)
(assert
  (forall ((X String) (Y String) (reg0 String))
    (=>
        (and
          (Acc X)
          (= X (str.++ "" reg0))
          (= Y (str.++ "" reg0))
          (str.in_re reg0 (re.* (re.union (str.to_re "A") (str.to_re "W") (str.to_re "C"))))
        )
      (Acc Y)
    )
  )
)


(check-sat)