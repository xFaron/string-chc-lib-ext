; Rewrite of ex3 with only one predicate
(declare-fun Acc (String) Bool)
; Init
(assert
  (forall ((X String))
    (=>
      (= X "")
      (Acc X)
    )
  )
)


; Bad zone
(assert
  (forall ((X String))
    (=>
      (and
             ; n*tn*
        (str.in_re X (re.++ (re.* (str.to_re "0")) (str.to_re "1") (str.to_re "1") (str.to_re "1")))
        (Acc X)
      )
      false
    )
  )
)

; Bad zone
(assert
  (forall ((X String))
    (=>
      (and
             ; n*tn*
        (str.in_re X (re.++ (re.* (re.union (str.to_re "0") (str.to_re "1"))) (str.to_re "0") (str.to_re "0")))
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
  (forall ((X String) (Y String) (A String))
    (=>
        (and
          (Acc Y)
          (= Y (str.++ A "1"))
          (= X (str.++ Y "0"))
          (str.in_re A (re.* (re.union (str.to_re "1") (str.to_re "0"))))
        )
      (Acc X)
    )
  )
)

(assert
  (forall ((X String) (Y String) (A String))
    (=>
        (and
          (Acc Y)
          (= Y (str.++ A "0"))
          (= X (str.++ Y "1"))
          (str.in_re A (re.* (re.union (str.to_re "1") (str.to_re "0"))))
        )
      (Acc X)
    )
  )
)

(assert
  (forall ((X String) (Y String) (A String))
    (=>
        (and
          (Acc Y)
          (= Y "")
          (= X (str.++ Y "1"))
          (str.in_re A (re.* (re.union (str.to_re "1") (str.to_re "0"))))
        )
      (Acc X)
    )
  )
)

(assert
  (forall ((X String) (Y String) (A String))
    (=>
        (and
          (Acc Y)
          (= Y "")
          (= X (str.++ Y "0"))
        )
      (Acc X)
    )
  )
)


(check-sat)
