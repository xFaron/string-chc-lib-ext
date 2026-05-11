(set-logic HORN)
; params_num: 1
; invs_num: 1
; monadic: True
; linear: True
; https://arxiv.org/pdf/2005.00990
; Rewrite of ex3 with only one predicate

(declare-fun Acc (String) Bool)
; Init
(assert
  (forall ((X String))
    (=>
      (str.in_re X (re.++ (str.to_re "0") (re.* (re.union (str.to_re "0") (str.to_re "1"))) (str.to_re "1")))
      (Acc X)
    )
  )
)

; Bad zone
(assert
  (forall ((X String))
    (=>
      (and
        (str.in_re X (re.++ (re.* (str.to_re "1")) (re.* (str.to_re "0"))))
        (Acc X)
      )
      false
    )
  )
)

(assert
  (forall ((X String) (Y String) (A String) (B String))
    (=>
        (and
          (Acc Y)
          (= Y (str.++ A "10" B))
          (= X (str.++ A "01" B))
          (str.in_re A (re.* (re.union (str.to_re "1") (str.to_re "0"))))
          (str.in_re B (re.* (re.union (str.to_re "1") (str.to_re "0"))))
        )
      (Acc X)
    )
  )
)

(check-sat)
