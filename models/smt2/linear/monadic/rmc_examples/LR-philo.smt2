(set-logic HORN)
; params_num: 1
; invs_num: 1
; monadic: True
; linear: True
(declare-fun Acc (String) Bool)

(assert
  (forall ((X String))
    (=>
      (str.in_re X (let ((a!1 (re.union (str.to_re "")                     (re.++ (str.to_re "T") (re.* (str.to_re "T"))))))  (re.++ (re.++ (re.++ (str.to_re "T") (str.to_re "T")) (str.to_re "T"))         (re.++ (re.* (str.to_re "T")) a!1))))
      (Acc X)
    )
  )
)



(assert
  (forall ((X String))
    (=>
      (and
      (str.in_re X (let ((a!1 (re.++ (re.* (re.++ (str.to_re "L") (str.to_re "L")))                  (str.to_re "L")))      (a!4 (re.++ (re.* (re.++ (str.to_re "L") (str.to_re "L")))                  (re.++ (str.to_re "L") (str.to_re "R")))))(let ((a!2 (re.union (str.to_re "L")                     (re.++ (re.++ (str.to_re "L") (str.to_re "L")) a!1)))      (a!5 (re.union (re.++ (str.to_re "L") (str.to_re "R"))                     (re.++ (re.++ (str.to_re "L") (str.to_re "L")) a!4))))(let ((a!3 (re.++ (re.* (re.++ (str.to_re "L") (str.to_re "L"))) a!2))      (a!6 (re.++ (re.* (re.++ (str.to_re "L") (str.to_re "L"))) a!5)))(let ((a!7 (re.union (re.++ (str.to_re "R") (str.to_re "R"))                     (re.++ (re.++ (str.to_re "R") (str.to_re "L")) a!6)))      (a!8 (re.union (str.to_re "R")                     (re.++ (re.++ (str.to_re "R") (str.to_re "L")) a!3))))(let ((a!9 (re.union a!8 (re.++ a!7 (re.++ (re.* a!7) a!8)))))(let ((a!10 (re.++ (re.union (str.to_re "R") (re.++ (str.to_re "L") a!6))                   (re.++ (re.* a!7) a!9))))  (re.union (re.union (str.to_re "") (re.++ (str.to_re "L") a!3)) a!10))))))))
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
          (= X (str.++ "R" reg0 "L" reg1))
          (= Y (str.++ "R" reg0 "E" reg1))
          (str.in_re reg0 (re.* (re.union (str.to_re "T") (str.to_re "L"))))
          (str.in_re reg1 (re.* (re.union (str.to_re "T") (str.to_re "L"))))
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
          (= X (str.++ "R" reg0))
          (= Y (str.++ "E" reg0))
          (str.in_re reg0 (re.* (re.union (str.to_re "T") (str.to_re "L"))))
        )
      (Acc Y)
    )
  )
)


(check-sat)