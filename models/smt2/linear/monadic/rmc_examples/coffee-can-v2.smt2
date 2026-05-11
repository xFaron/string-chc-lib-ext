(set-logic HORN)
; params_num: 1
; invs_num: 1
; monadic: True
; linear: True
(declare-fun Acc (String) Bool)

(assert
  (forall ((X String))
    (=>
      (str.in_re X (let ((a!1 (re.* (re.union (str.to_re "0")                           (re.++ (str.to_re "1") (str.to_re "1")))))      (a!4 (re.union (str.to_re "")                     (re.++ (str.to_re "1") (re.* (str.to_re "1")))))      (a!6 (re.union (str.to_re "")                     (re.++ (str.to_re "0") (re.* (str.to_re "0"))))))(let ((a!2 (re.++ (re.union (str.to_re "0")                            (re.++ (str.to_re "1") (str.to_re "1")))                  (re.++ a!1 (str.to_re "2")))))(let ((a!3 (re.++ (str.to_re "1") (re.++ a!1 (re.union (str.to_re "2") a!2)))))(let ((a!5 (re.++ a!3 (re.++ (re.* (str.to_re "1")) a!4))))(let ((a!7 (re.++ a!5 (re.++ (re.* (str.to_re "0")) a!6))))  (re.union a!5 a!7)))))))
      (Acc X)
    )
  )
)



(assert
  (forall ((X String))
    (=>
      (and
      (str.in_re X (let ((a!1 (re.++ (str.to_re "0")                  (re.++ (re.* (str.to_re "0")) (str.to_re "2"))))      (a!3 (re.union (str.to_re "")                     (re.++ (str.to_re "0") (re.* (str.to_re "0"))))))(let ((a!2 (re.++ (re.++ (re.* (str.to_re "0")) (re.union (str.to_re "2") a!1))                  (str.to_re "1"))))  (re.++ a!2 (re.++ (re.* (str.to_re "0")) a!3)))))
        (Acc X)
      )
      false
    )
  )
)



(assert
  (forall ((X String) (Y String) (reg0 String) (reg1 String) (reg2 String))
    (=>
        (and
          (Acc X)
          (= X (str.++ "" reg0 "2" reg1 "1" "1" reg2))
          (= Y (str.++ "" reg0 "2" reg1 "1" "0" reg2))
          (str.in_re reg0 (re.* (re.union (str.to_re "1") (str.to_re "0"))))
          (str.in_re reg1 (re.* (str.to_re "1")))
          (str.in_re reg2 (re.* (str.to_re "0")))
        )
      (Acc Y)
    )
  )
)
(assert
  (forall ((X String) (Y String) (reg0 String) (reg1 String) (reg2 String) (reg3 String))
    (=>
        (and
          (Acc X)
          (= X (str.++ "" reg0 "1" "1" reg1 "2" reg2 "0" reg3))
          (= Y (str.++ "" reg0 "0" "0" reg1 "2" reg2 "1" reg3))
          (str.in_re reg0 (re.* (str.to_re "1")))
          (str.in_re reg1 (re.* (str.to_re "0")))
          (str.in_re reg2 (re.* (str.to_re "1")))
          (str.in_re reg3 (re.* (str.to_re "0")))
        )
      (Acc Y)
    )
  )
)
(assert
  (forall ((X String) (Y String) (reg0 String) (reg1 String) (reg2 String) (reg3 String))
    (=>
        (and
          (Acc X)
          (= X (str.++ "" reg0 "1" reg1 "2" reg2 "1" reg3))
          (= Y (str.++ "" reg0 "1" reg1 "2" reg2 "0" reg3))
          (str.in_re reg0 (re.* (str.to_re "1")))
          (str.in_re reg1 (re.* (str.to_re "0")))
          (str.in_re reg2 (re.* (str.to_re "1")))
          (str.in_re reg3 (re.* (str.to_re "0")))
        )
      (Acc Y)
    )
  )
)


(check-sat)