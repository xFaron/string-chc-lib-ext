; w contains at least one 0 and at most one 1
; The set of all strings at most two zeros
(declare-fun Acc (String) Bool)
; Init
(assert
  (forall ((X String))
    (=>
      (= X "0")
      (Acc X)
    )
  )
)


; Bad zone
(assert
  (forall ((X String) (A String))
    (=>
      (and
        (str.in_re X (re.* (str.to_re "1")))
        (Acc X)
      )
      false
    )
  )
)

(assert
  (forall ((X String) (A String))
    (=>
      (and
        (str.in_re X (re.++ (re.* (re.union (str.to_re "0") (str.to_re "1"))) 
                            (str.to_re "1") 
                            (re.* (re.union (str.to_re "0") (str.to_re "1"))) 
                            (str.to_re "1") 
                            (re.* (re.union (str.to_re "0") (str.to_re "1")))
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
  (forall ((X String) (Y String) (A String))
    (=>
        (and
          (Acc Y)
          (= Y (str.++ A "0"))
          (str.in_re A (re.* (str.to_re "0")))
          (= X (str.++ Y "0"))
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
          (= X "1")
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
          (= Y (str.++ A "0"))
          (str.in_re A (re.* (str.to_re "0")))
          (= X (str.++ Y "1"))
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
          (= Y (str.++ A "1"))
          (str.in_re A (re.* (str.to_re "0")))
          (= X (str.++ Y "0"))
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
          (= Y A)
          (str.in_re A (re.* (str.to_re "0")))
          (= X (str.++ Y "0"))
        )
      (Acc X)
    )
  )
)
 
 

(check-sat)
