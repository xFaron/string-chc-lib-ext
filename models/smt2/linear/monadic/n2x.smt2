(set-logic HORN)
; params_num: 1
; invs_num: 1
; monadic: True
; linear: True

; the set of all words that do not contains two consecutive 1's
(declare-fun Acc (String) Bool)
; Init
(assert
  (forall ((X String))
    (=>
      ; tn*
      (or 
        (= X "1")
        (= X "0")
      )
      (Acc X)
    )
  )
)

; Bad zone
(assert
  (forall ((X String) (A String) (B String))
    (=>
      (and
        (= X (str.++ A "1" "1" B))
        (Acc X)
        (str.in_re A (re.* (re.union (str.to_re "1") (str.to_re "0"))))
        (str.in_re B (re.* (re.union (str.to_re "1") (str.to_re "0"))))
      )
      false
    )
  )
)

; Transition
(assert
  (forall ((X String) (Y String) (A String))
    (=>
        (and
          (Acc Y)
          (= Y "1")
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
          (= Y "0")
          (= X (str.++ Y A))
          (str.in_re A (re.union (str.to_re "1") (str.to_re "0")))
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
            (= Y (str.++ A "0" "1"))
          (str.in_re A (re.* (re.union (str.to_re "1") (str.to_re "0"))))
          (= X (str.++ Y "0"))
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
          (= Y (str.++ A "1" "0"))
          (str.in_re A (re.* (re.union (str.to_re "1") (str.to_re "0"))))
          (= X (str.++ Y B))
          (str.in_re B (re.union (str.to_re "1") (str.to_re "0")))
        )
      (Acc X)
    )
  )
)


 

(check-sat)
 