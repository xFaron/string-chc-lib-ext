; w has exactly one pair of consecutive 0s.
(declare-fun Acc (String) Bool)
; Init
(assert
  (forall ((X String))
    (=>
      (= X "00")
      (Acc X)
    )
  )
)


; Bad zone
(assert
  (forall ((X String))
    (=>
      (and
        (not (str.in_re X (re.union (re.* (str.to_re "1"))
            (re.++ (re.* (str.to_re "1")) (str.to_re "0") (re.* (str.to_re "1")))
            (re.++ (re.* (str.to_re "1")) (str.to_re "0") (re.* (str.to_re "1")) (str.to_re "0") (re.* (str.to_re "1")))
            )
        ))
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
  (forall ((X String) (Y String))
    (=>
        (and
          (Acc Y)
          (= Y "")
          (= X "1")
        )
      (Acc X)
    )
  )
)

(assert
  (forall ((X String) (Y String))
    (=>
        (and
          (Acc Y)
          (= Y "")
          (= X "0")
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
          (= Y (str.++ A))
          (= X (str.++ Y "1"))
          (str.in_re A  (re.++ (re.* (str.to_re "1")) (str.to_re "0") (re.* (str.to_re "1")) (str.to_re "0") (re.* (str.to_re "1"))))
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
          (= Y (str.++ A))
          (= X (str.++ Y "1"))
          (not (str.in_re A  (re.++ (re.* (str.to_re "1")) (str.to_re "0") (re.* (str.to_re "1")) (str.to_re "0") (re.* (str.to_re "1")))))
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
          (= Y (str.++ A))
          (= X (str.++ Y "0"))
          (not (str.in_re A  (re.++ (re.* (str.to_re "1")) (str.to_re "0") (re.* (str.to_re "1")) (str.to_re "0") (re.* (str.to_re "1")))))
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
