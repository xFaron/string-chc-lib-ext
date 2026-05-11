(set-logic HORN)
; params_num: 1
; invs_num: 1
; monadic: True
; linear: True
(declare-fun Acc (String) Bool)

(assert
  (forall ((X String))
    (=>
      (str.in_re X (let ((a!1 (re.++ (re.* (re.++ (str.to_re "W") (str.to_re "W")))                  (re.++ (str.to_re "W") (str.to_re "W"))))      (a!5 (re.union (str.to_re "")                     (re.++ (str.to_re "0") (re.* (str.to_re "0")))))      (a!12 (re.union (str.to_re "")                      (re.++ (str.to_re "B") (re.* (str.to_re "B")))))      (a!14 (re.union (str.to_re "")                      (re.++ (str.to_re "1") (re.* (str.to_re "1"))))))(let ((a!2 (re.union (re.++ (str.to_re "W") (str.to_re "W"))                     (re.++ (re.++ (str.to_re "W") (str.to_re "W")) a!1)))      (a!7 (re.++ (str.to_re "W") (re.++ (re.* (str.to_re "0")) a!5))))(let ((a!3 (re.++ (re.* (re.++ (str.to_re "W") (str.to_re "W"))) a!2))      (a!8 (re.++ (re.* (re.++ (str.to_re "W") (str.to_re "W"))) a!7)))(let ((a!4 (re.union (re.union (re.++ (str.to_re "O") (str.to_re "W"))                               (str.to_re "E"))                     (re.++ (re.++ (str.to_re "O") (str.to_re "W")) a!3)))      (a!9 (re.union a!7 (re.++ (re.++ (str.to_re "W") (str.to_re "W")) a!8))))(let ((a!6 (re.++ a!4 (re.++ (re.* (str.to_re "0")) a!5)))      (a!10 (re.++ (re.* (re.++ (str.to_re "W") (str.to_re "W"))) a!9)))(let ((a!11 (re.union a!6 (re.++ (re.++ (str.to_re "E") (str.to_re "W")) a!10))))(let ((a!13 (re.++ a!11 (re.++ (re.* (str.to_re "B")) a!12))))(let ((a!15 (re.++ a!13 (re.++ (re.* (str.to_re "1")) a!14))))  (re.union a!13 a!15))))))))))
      (Acc X)
    )
  )
)



(assert
  (forall ((X String))
    (=>
      (and
      (str.in_re X (let ((a!1 (re.++ (str.to_re "0")                  (re.++ (re.* (str.to_re "0")) (str.to_re "B"))))      (a!3 (re.union (str.to_re "")                     (re.++ (str.to_re "1") (re.* (str.to_re "1"))))))(let ((a!2 (re.++ (str.to_re "O")                  (re.++ (re.* (str.to_re "0")) (re.union (str.to_re "B") a!1))))      (a!5 (re.union (str.to_re "") (re.++ (re.* (str.to_re "1")) a!3))))(let ((a!4 (re.++ a!2 (re.++ (re.* (str.to_re "1")) a!3)))      (a!6 (re.++ (str.to_re "0") (re.++ (re.* (str.to_re "0")) a!5))))(let ((a!7 (re.++ (re.++ (str.to_re "E") (str.to_re "W"))                  (re.++ (re.* (str.to_re "0")) (re.union a!5 a!6)))))  (re.union a!4 a!7))))))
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
          (= X (str.++ "O" "" reg0 "B" "B" reg1))
          (= Y (str.++ "O" "" reg0 "B" "1" reg1))
          (str.in_re reg0 (re.* (re.union (str.to_re "W") (str.to_re "0") (str.to_re "B"))))
          (str.in_re reg1 (re.* (str.to_re "1")))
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
          (= X (str.++ "O" "" reg0 "W" "W" reg1 "1" reg2))
          (= Y (str.++ "O" "" reg0 "0" "0" reg1 "B" reg2))
          (str.in_re reg0 (re.* (str.to_re "W")))
          (str.in_re reg1 (re.* (re.union (str.to_re "0") (str.to_re "B"))))
          (str.in_re reg2 (re.* (str.to_re "1")))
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
          (= X (str.++ "O" "" reg0 "W" reg1 "B" reg2))
          (= Y (str.++ "O" "" reg0 "W" reg1 "1" reg2))
          (str.in_re reg0 (re.* (str.to_re "W")))
          (str.in_re reg1 (re.* (re.union (str.to_re "0") (str.to_re "B"))))
          (str.in_re reg2 (re.* (str.to_re "1")))
        )
      (Acc Y)
    )
  )
)


(check-sat)