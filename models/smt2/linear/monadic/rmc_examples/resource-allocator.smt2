(set-logic HORN)
; params_num: 1
; invs_num: 1
; monadic: True
; linear: True
(declare-fun Acc (String) Bool)

(assert
  (forall ((X String))
    (=>
      (str.in_re X (let ((a!1 (re.union (str.to_re "")                     (re.++ (str.to_re "i") (re.* (str.to_re "i"))))))  (re.++ (re.++ (str.to_re "i") (str.to_re "i"))         (re.++ (re.* (str.to_re "i")) a!1))))
      (Acc X)
    )
  )
)



(assert
  (forall ((X String))
    (=>
      (and
      (str.in_re X (let ((a!1 (re.++ (re.* (re.union (str.to_re "i") (str.to_re "r")))                  (str.to_re "c")))      (a!5 (re.* (re.union (re.union (str.to_re "c") (str.to_re "i"))                           (str.to_re "r")))))(let ((a!2 (re.union (str.to_re "c")                     (re.++ (re.union (str.to_re "i") (str.to_re "r")) a!1)))      (a!6 (re.++ (re.union (re.union (str.to_re "c") (str.to_re "i"))                            (str.to_re "r"))                  a!5)))(let ((a!3 (re.++ (re.* (re.union (str.to_re "i") (str.to_re "r"))) a!2)))(let ((a!4 (re.++ (re.++ (re.union (str.to_re "c") (str.to_re "i")) a!3) a!3)))  (re.++ a!4 (re.++ a!5 (re.union (str.to_re "") a!6))))))))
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
          (= X (str.++ "c" reg0 "i" reg1))
          (= Y (str.++ "c" reg0 "r" reg1))
          (str.in_re reg0 (re.* (re.union (str.to_re "i") (str.to_re "r") (str.to_re "c"))))
          (str.in_re reg1 (re.* (re.union (str.to_re "i") (str.to_re "r") (str.to_re "c"))))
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
          (= X (str.++ "i" reg0 "r" reg1))
          (= Y (str.++ "c" reg0 "c" reg1))
          (str.in_re reg0 (re.* (re.union (str.to_re "i") (str.to_re "r") (str.to_re "c"))))
          (str.in_re reg1 (re.* (re.union (str.to_re "i") (str.to_re "r") (str.to_re "c"))))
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
          (= X (str.++ "c" reg0 "c" reg1))
          (= Y (str.++ "i" reg0 "i" reg1))
          (str.in_re reg0 (re.* (re.union (str.to_re "i") (str.to_re "r") (str.to_re "c"))))
          (str.in_re reg1 (re.* (re.union (str.to_re "i") (str.to_re "r") (str.to_re "c"))))
        )
      (Acc Y)
    )
  )
)


(check-sat)