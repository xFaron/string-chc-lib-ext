(set-logic HORN)
; params_num: 1
; invs_num: 1
; monadic: True
; linear: True
(declare-fun Acc (String) Bool)

(assert
  (forall ((X String))
    (=>
      (str.in_re X (let ((a!1 (re.union (str.to_re "")                     (re.++ (str.to_re "0") (re.* (str.to_re "0"))))))  (re.++ (re.++ (str.to_re "1") (str.to_re "0"))         (re.++ (re.* (str.to_re "0")) a!1))))
      (Acc X)
    )
  )
)



(assert
  (forall ((X String))
    (=>
      (and
      (str.in_re X (let ((a!1 (re.union (re.union (re.union (str.to_re "2") (str.to_re "0"))                               (str.to_re "3"))                     (str.to_re "1")))      (a!4 (re.union (re.union (re.union (str.to_re "2") (str.to_re "0"))                               (str.to_re "7"))                     (str.to_re "3"))))(let ((a!2 (re.++ a!1                  (re.++ (re.* a!1) (re.union (str.to_re "7") (str.to_re "6")))))      (a!5 (re.* (re.union (re.union a!4 (str.to_re "1")) (str.to_re "6")))))(let ((a!3 (re.++ (re.* a!1)                  (re.union (re.union (str.to_re "7") (str.to_re "6")) a!2)))      (a!6 (re.++ (re.union (re.union a!4 (str.to_re "1")) (str.to_re "6")) a!5)))  (re.++ (re.++ a!3 a!3) (re.++ a!5 (re.union (str.to_re "") a!6)))))))
        (Acc X)
      )
      false
    )
  )
)



(assert
  (forall ((X String) (Y String) (reg0 String) (reg1 String))
    (=>
        (and
          (Acc X)
          (= X (str.++ "" reg0 "1" reg1))
          (= Y (str.++ "" reg0 "3" reg1))
          (str.in_re reg0 (re.* (re.union (str.to_re "0") (str.to_re "1") (str.to_re "2") (str.to_re "3") (str.to_re "6") (str.to_re "7"))))
          (str.in_re reg1 (re.* (re.union (str.to_re "0") (str.to_re "1") (str.to_re "2") (str.to_re "3") (str.to_re "6") (str.to_re "7"))))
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
          (= X (str.++ "" reg0 "7" reg1))
          (= Y (str.++ "" reg0 "1" reg1))
          (str.in_re reg0 (re.* (re.union (str.to_re "0") (str.to_re "1") (str.to_re "2") (str.to_re "3") (str.to_re "6") (str.to_re "7"))))
          (str.in_re reg1 (re.* (re.union (str.to_re "0") (str.to_re "1") (str.to_re "2") (str.to_re "3") (str.to_re "6") (str.to_re "7"))))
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
          (= X (str.++ "" reg0 "3" reg1))
          (= Y (str.++ "" reg0 "7" reg1))
          (str.in_re reg0 (re.* (re.union (str.to_re "0") (str.to_re "1") (str.to_re "2") (str.to_re "3") (str.to_re "6") (str.to_re "7"))))
          (str.in_re reg1 (re.* (re.union (str.to_re "0") (str.to_re "1") (str.to_re "2") (str.to_re "3") (str.to_re "6") (str.to_re "7"))))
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
          (= X (str.++ "" reg0 "1" "2" reg1))
          (= Y (str.++ "" reg0 "0" "3" reg1))
          (str.in_re reg0 (re.* (re.union (str.to_re "0") (str.to_re "1") (str.to_re "2") (str.to_re "3") (str.to_re "6") (str.to_re "7"))))
          (str.in_re reg1 (re.* (re.union (str.to_re "0") (str.to_re "1") (str.to_re "2") (str.to_re "3") (str.to_re "6") (str.to_re "7"))))
        )
      (Acc Y)
    )
  )
)


(check-sat)