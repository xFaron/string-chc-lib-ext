(set-logic HORN)
; params_num: 1
; invs_num: 1
; monadic: True
; linear: True
(declare-fun Acc (String) Bool)

(assert
  (forall ((X String))
    (=>
      (str.in_re X (let ((a!1 (re.++ (re.* (re.union (str.to_re "N") (str.to_re "T")))                  (str.to_re "T")))      (a!4 (re.++ (re.union (str.to_re "N") (str.to_re "T"))                  (re.* (re.union (str.to_re "N") (str.to_re "T"))))))(let ((a!2 (re.union (str.to_re "T")                     (re.++ (re.union (str.to_re "N") (str.to_re "T")) a!1)))      (a!5 (re.++ (re.* (re.union (str.to_re "N") (str.to_re "T")))                  (re.union (str.to_re "") a!4))))(let ((a!3 (re.++ (re.* (re.union (str.to_re "N") (str.to_re "T"))) a!2)))  (re.++ (re.++ a!3 a!3) a!5)))))
      (Acc X)
    )
  )
)



(assert
  (forall ((X String))
    (=>
      (and
      (str.in_re X (let ((a!1 (re.union (str.to_re "")                     (re.++ (str.to_re "N") (re.* (str.to_re "N"))))))  (re.++ (re.* (str.to_re "N")) a!1)))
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
          (= X (str.++ "" reg0 "T" "T" reg1))
          (= Y (str.++ "" reg0 "N" "T" reg1))
          (str.in_re reg0 (re.* (re.union (str.to_re "N") (str.to_re "T"))))
          (str.in_re reg1 (re.* (re.union (str.to_re "N") (str.to_re "T"))))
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
          (= X (str.++ "" reg0 "T" "T" reg1))
          (= Y (str.++ "" reg0 "T" "N" reg1))
          (str.in_re reg0 (re.* (re.union (str.to_re "N") (str.to_re "T"))))
          (str.in_re reg1 (re.* (re.union (str.to_re "N") (str.to_re "T"))))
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
          (= X (str.++ "" "T" reg0 "T"))
          (= Y (str.++ "" "T" reg0 "N"))
          (str.in_re reg0 (re.* (re.union (str.to_re "N") (str.to_re "T"))))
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
          (= X (str.++ "" "T" reg0 "T"))
          (= Y (str.++ "" "N" reg0 "T"))
          (str.in_re reg0 (re.* (re.union (str.to_re "N") (str.to_re "T"))))
        )
      (Acc Y)
    )
  )
)


(check-sat)