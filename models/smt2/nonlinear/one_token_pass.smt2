(set-logic HORN)

; Rewrite of ex3 with only one predicate
(declare-fun Acc1 (String) Bool)
(declare-fun Acc2 (String) Bool)
(declare-fun Acc3 (String) Bool)

; Init
(assert
  (forall ((X String))
    (=>
      ; tn*
      (str.in_re X (re.++ (str.to_re "t") (re.* (str.to_re "n"))))
      (Acc1 X)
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
        (Acc1 X)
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
          (Acc1 Y)
          (Acc2 Y)
          (Acc3 Y)
          (= Y (str.++ A "tn" B))
          (= X (str.++ A "nt" B))
          (str.in_re A (re.* (str.to_re "n")))
          (str.in_re B (re.* (str.to_re "n")))
        )
      (Acc1 X)
    )
  )
)
 


(check-sat)
