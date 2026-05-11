(set-logic HORN)
; params_num: 1
; invs_num: 1
; monadic: True
; linear: True
; Rewrite of ex3 with only one predicate
(declare-fun Acc (String) Bool)
; Init
(assert
  (forall ((X String))
    (=>
      ; (tbm)n*
      (str.in_re X (re.++ (str.to_re "tb") (re.* (str.to_re "n"))))
      (Acc X)
    )
  )
)


; Bad zone
(assert
  (forall ((X String))
    (=>
      (and
        (str.in_re X (re.++ (re.* (str.to_re "n")) (str.to_re "t") (re.* (str.to_re "n"))))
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
        (str.in_re X (re.++ (re.* (str.to_re "n")) (str.to_re "b") (re.* (str.to_re "n"))))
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
        (str.in_re X (re.++ (re.* (str.to_re "n")) (str.to_re "m") (re.* (str.to_re "n"))))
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
  (forall ((X String) (Y String) (A String) (B String) (C String))
    (=>
        (and
          (Acc Y)
          (= Y (str.++ A "t" C B))
          (= X (str.++ A C "t" B))
          (str.in_re A (re.* re.allchar))
          (str.in_re A re.allchar)
          (str.in_re B (re.* re.allchar))
        )
      (Acc X)
    )
  )
)

(assert
  (forall ((X String) (Y String) (A String) (B String) (C String))
    (=>
        (and
          (Acc Y)
          (= Y (str.++ A "b" C B))
          (= X (str.++ A C "b" B))
          (str.in_re A (re.* re.allchar))
          (str.in_re A re.allchar)
          (str.in_re B (re.* re.allchar))
        )
      (Acc X)
    )
  )
)

(assert
  (forall ((X String) (Y String) (A String) (B String) (C String))
    (=>
        (and
          (Acc Y)
          (= Y (str.++ A "m" C B))
          (= X (str.++ A C "m" B))
          (str.in_re A (re.* re.allchar))
          (str.in_re A re.allchar)
          (str.in_re B (re.* re.allchar))
        )
      (Acc X)
    )
  )
)
(check-sat)
