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
      ; tn*
      (str.in_re X (re.++ (re.range "a" "z") (re.range "a" "z")))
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
        (not (str.in_re X (re.++ (re.range "a" "z") (re.range "a" "z")  (re.* (re.range "a" "z")))))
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
          (Acc X)
          (str.in_re A (re.range "a" "z"))
          (= Y (str.++ X A))
        )
      (Acc Y)
    )
  )
)

(check-sat)
