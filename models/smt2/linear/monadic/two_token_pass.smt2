(set-logic HORN)
; params_num: 1
; invs_num: 1
; monadic: True
; linear: True
(declare-fun Acc (String) Bool)
; Init
(assert
  (forall ((X String))
    (=>
      (str.in_re X (re.++ (str.to_re "20") (re.* (str.to_re "0"))))
      (Acc X)
    )
  )
)

(assert
  (forall ((X String))
    (=>
      (and
        (str.in_re X (re.++ (re.* (str.to_re "0")) (str.to_re "01") (re.* (str.to_re "0"))))
        (Acc X)
      )
      false
    )
  )
)

(assert
  (forall ((X String))
    (=>
      (and
        (str.in_re X (re.++ (re.* (str.to_re "0")) (str.to_re "10") (re.* (str.to_re "0"))))
        (Acc X)
      )
      false
    )
  )
)

(assert
  (forall ((X String))
    (=>
      (and
        (str.in_re X (re.++ (re.* (str.to_re "0")) (str.to_re "00") (re.* (str.to_re "0"))))
        (Acc X)
      )
      false
    )
  )
)


; Transition
; if Y = AtnB for some A and B is accessible, then
;    X = AntB is also accessible
(assert
  (forall ((X String) (Y String) (A String) (B String))
    (=>
        (and
          (Acc Y)
          (= Y (str.++ A "10" B))
          (= X (str.++ A "01" B))
          (str.in_re A (re.* (str.to_re "0")))
          (str.in_re B (re.* (str.to_re "0")))
        )
      (Acc X)
    )
  )
)

(assert
  (forall ((X String) (Y String) (A String) (B String) )
    (=>
        (and
          (Acc Y)
          (= Y (str.++ A "20" B))
          (= X (str.++ A "11" B))
          (str.in_re A (re.* (str.to_re "0")))
          (str.in_re B (re.* (str.to_re "0")))
        )
      (Acc X)
    )
  )
)

(assert
  (forall ((X String) (Y String) (A String) (B String))
    (=>
        (and
          (Acc Y)
          (= Y (str.++ A "11" B))
          (= X (str.++ A "02" B))
          (str.in_re A (re.* (str.to_re "0")))
          (str.in_re B (re.* (str.to_re "0")))
        )
      (Acc X)
    )
  )
)

(check-sat)