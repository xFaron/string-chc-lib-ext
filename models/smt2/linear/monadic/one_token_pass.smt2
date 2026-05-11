; Rewrite of ex3 with only one predicate
(declare-fun Acc (String) Bool)
; Init
(assert
  (forall ((X String))
    (=>
      ; tn*
      (str.in_re X (re.++ (str.to_re "t") (re.* (str.to_re "n"))))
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
        (not (str.in_re X (re.++ (re.* (str.to_re "n")) (str.to_re "t") (re.* (str.to_re "n")))))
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
          (= Y (str.++ A "tn" B))
          (= X (str.++ A "nt" B))
          (str.in_re A (re.* (str.to_re "n")))
          (str.in_re B (re.* (str.to_re "n")))
        )
      (Acc X)
    )
  )
)

(check-sat)
