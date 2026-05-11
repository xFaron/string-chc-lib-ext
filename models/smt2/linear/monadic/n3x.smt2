(set-logic HORN)
; params_num: 1
; invs_num: 1
; monadic: True
; linear: True

; the set of all words that do not contains three consecutive same word
(declare-fun Acc (String) Bool)
; Init
(assert
  (forall ((X String))
    (=>
      ; tn*
      (or 
        (= X "a")
        (= X "b")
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
             (or 
                (= X (str.++ A "a" "a" "a" B))
                (= X (str.++ A "b" "b" "b" B) )
                
                
              )        
        (Acc X)
        (str.in_re A (re.* (re.union (str.to_re "a") (str.to_re "b"))))
        (str.in_re B (re.* (re.union (str.to_re "a") (str.to_re "b"))))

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
          (or 
            (= Y "a")
            (= Y "b")
          )
          (= X (str.++ Y A))
          (str.in_re A (re.union (str.to_re "a") (str.to_re "b")))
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
          (or 
            (= Y (str.++ A "b" "a"))
            (= Y (str.++ A "a" "b"))
          )
          (str.in_re A (re.* (re.union (str.to_re "a") (str.to_re "b"))))
          (= X (str.++ Y B))
          (str.in_re B (re.union (str.to_re "a") (str.to_re "b")))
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
          (= Y (str.++ A "b" "a" "a"))
          (str.in_re A (re.* (re.union (str.to_re "a") (str.to_re "b"))))
          (= X (str.++ Y "b"))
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
          (= Y (str.++ A "a" "b" "b"))
          (str.in_re A (re.* (re.union (str.to_re "a") (str.to_re "b"))))
          (= X (str.++ Y "a"))
        )
      (Acc X)
    )
  )
)

(check-sat)
 