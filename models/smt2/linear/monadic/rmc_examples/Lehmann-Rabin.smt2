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
      (str.in_re X (let ((a!1 (re.++ (re.++ (re.union (str.to_re "H") (str.to_re "Sl"))                         (re.union (str.to_re "H") (str.to_re "Sr")))                  (re.union (str.to_re "H") (str.to_re "Wl"))))      (a!2 (re.union (str.to_re "")                     (re.++ (str.to_re "H") (re.* (str.to_re "H"))))))  (re.++ a!1 (re.++ (re.* (str.to_re "H")) a!2))))
      (Acc X)
    )
  )
)



; Bad zone
(assert
  (forall ((X String))
    (=>
      (and
      (str.in_re X (let ((a!1 (re.union (re.union (re.union (str.to_re "Sr") (str.to_re "Wr"))                                (str.to_re "Sl"))                      (str.to_re "H")))       (a!5 (re.union (re.union (re.union (str.to_re "E") (str.to_re "Sr"))                                (str.to_re "Wr"))                      (str.to_re "Sl")))) (let ((a!2 (re.++ (re.* (re.union a!1 (str.to_re "Wl"))) (str.to_re "E")))       (a!6 (re.* (re.union (re.union a!5 (str.to_re "H")) (str.to_re "Wl"))))) (let ((a!3 (re.union (str.to_re "E")                      (re.++ (re.union a!1 (str.to_re "Wl")) a!2)))       (a!7 (re.++ (re.union (re.union a!5 (str.to_re "H")) (str.to_re "Wl"))                   a!6))) (let ((a!4 (re.++ (re.* (re.union a!1 (str.to_re "Wl"))) a!3)))   (re.++ (re.++ a!4 (str.to_re "E")) (re.++ a!6 (re.union (str.to_re "") a!7))))))))
        (Acc X)
      )
      false
    )
  )
)



(assert
    (forall ((X String) (Y String) (A0 String) (A1 String))
        (=>
            (or
                (and
                    (Acc Y)
                    (= Y (str.++ "" A0 "H" "H" "Wl" "Wr" A1))
                    (= X (str.++ "" A0 "Wl" "Wr" "Sl" "Sr" A1))
                    (str.in_re A0 (re.* (re.union (str.to_re "H") (str.to_re "Wl") (str.to_re "Wr") (str.to_re "Sl") (str.to_re "Sr"))))
                    (str.in_re A1 (re.* (re.union (str.to_re "H") (str.to_re "Wl") (str.to_re "Wr") (str.to_re "Sl") (str.to_re "Sr"))))

                )
                (and
                    (Acc Y)
                    (= Y (str.++ "" A0 "H" "H" "Wl" "Wr" A1))
                    (= X (str.++ "" A0 "Wl" "Wr" "Sl" "Sr" A1))
                    (str.in_re A0 (re.* (re.union (str.to_re "H") (str.to_re "Wl") (str.to_re "Wr") (str.to_re "Sl") (str.to_re "Sr"))))
                    (str.in_re A1 (re.* (re.union (str.to_re "H") (str.to_re "Wl") (str.to_re "Wr") (str.to_re "Sl") (str.to_re "Sr"))))

                )
                (and
                    (Acc Y)
                    (= Y (str.++ "" A0 "H" "H" "Wl" "Wr" A1))
                    (= X (str.++ "" A0 "Wl" "Wr" "Sl" "Sr" A1))
                    (str.in_re A0 (re.* (re.union (str.to_re "H") (str.to_re "Wl") (str.to_re "Wr") (str.to_re "Sl") (str.to_re "Sr"))))
                    (str.in_re A1 (re.* (re.union (str.to_re "H") (str.to_re "Wl") (str.to_re "Wr") (str.to_re "Sl") (str.to_re "Sr"))))

                )
                (and
                    (Acc Y)
                    (= Y (str.++ "" A0 "H" "H" "Wl" "Wr" A1))
                    (= X (str.++ "" A0 "Wl" "Wr" "Sl" "Sr" A1))
                    (str.in_re A0 (re.* (re.union (str.to_re "H") (str.to_re "Wl") (str.to_re "Wr") (str.to_re "Sl") (str.to_re "Sr"))))
                    (str.in_re A1 (re.* (re.union (str.to_re "H") (str.to_re "Wl") (str.to_re "Wr") (str.to_re "Sl") (str.to_re "Sr"))))

                )
                (and
                    (Acc Y)
                    (= Y (str.++ "" A0 "H" "Wl" "Wr" "Sl" "Sr" A1))
                    (= X (str.++ "" A0 "H" "Wl" "Wr" "Sl" "E" A1))
                    (str.in_re A0 (re.* (re.union (str.to_re "H") (str.to_re "Wl") (str.to_re "Wr") (str.to_re "Sl") (str.to_re "Sr"))))
                    (str.in_re A1 (re.* (re.union (str.to_re "H") (str.to_re "Wl") (str.to_re "Wr") (str.to_re "Sl") (str.to_re "Sr"))))

                )
                (and
                    (Acc Y)
                    (= Y (str.++ "" A0 "H" "Wl" "Wr" "Sl" "Sr" A1))
                    (= X (str.++ "" A0 "H" "Wl" "Wr" "Sl" "E" A1))
                    (str.in_re A0 (re.* (re.union (str.to_re "H") (str.to_re "Wl") (str.to_re "Wr") (str.to_re "Sl") (str.to_re "Sr"))))
                    (str.in_re A1 (re.* (re.union (str.to_re "H") (str.to_re "Wl") (str.to_re "Wr") (str.to_re "Sl") (str.to_re "Sr"))))

                )
                (and
                    (Acc Y)
                    (= Y (str.++ "" A0 "H" "Wl" "Wr" "Sl" "Sr" A1))
                    (= X (str.++ "" A0 "H" "Wl" "Wr" "Sl" "E" A1))
                    (str.in_re A0 (re.* (re.union (str.to_re "H") (str.to_re "Wl") (str.to_re "Wr") (str.to_re "Sl") (str.to_re "Sr"))))
                    (str.in_re A1 (re.* (re.union (str.to_re "H") (str.to_re "Wl") (str.to_re "Wr") (str.to_re "Sl") (str.to_re "Sr"))))

                )
                (and
                    (Acc Y)
                    (= Y (str.++ "" A0 "H" "Wl" "Wr" "Sl" "Sr" A1))
                    (= X (str.++ "" A0 "H" "Wl" "Wr" "Sl" "E" A1))
                    (str.in_re A0 (re.* (re.union (str.to_re "H") (str.to_re "Wl") (str.to_re "Wr") (str.to_re "Sl") (str.to_re "Sr"))))
                    (str.in_re A1 (re.* (re.union (str.to_re "H") (str.to_re "Wl") (str.to_re "Wr") (str.to_re "Sl") (str.to_re "Sr"))))

                )
                (and
                    (Acc Y)
                    (= Y (str.++ "" A0 "Sr" "Sr" A1))
                    (= X (str.++ "" A0 "Sr" "H" A1))
                    (str.in_re A0 (re.* (re.union (str.to_re "H") (str.to_re "Wl") (str.to_re "Wr") (str.to_re "Sl") (str.to_re "Sr"))))
                    (str.in_re A1 (re.* (re.union (str.to_re "H") (str.to_re "Wl") (str.to_re "Wr") (str.to_re "Sl") (str.to_re "Sr"))))

                )
                (and
                    (Acc Y)
                    (= Y (str.++ "" A0 "Sl" "H" "Wl" "Wr" "Sr" A1))
                    (= X (str.++ "" A0 "E" "H" "Wl" "Wr" "Sr" A1))
                    (str.in_re A0 (re.* (re.union (str.to_re "H") (str.to_re "Wl") (str.to_re "Wr") (str.to_re "Sl") (str.to_re "Sr"))))
                    (str.in_re A1 (re.* (re.union (str.to_re "H") (str.to_re "Wl") (str.to_re "Wr") (str.to_re "Sl") (str.to_re "Sr"))))

                )
                (and
                    (Acc Y)
                    (= Y (str.++ "" A0 "Sl" "H" "Wl" "Wr" "Sr" A1))
                    (= X (str.++ "" A0 "E" "H" "Wl" "Wr" "Sr" A1))
                    (str.in_re A0 (re.* (re.union (str.to_re "H") (str.to_re "Wl") (str.to_re "Wr") (str.to_re "Sl") (str.to_re "Sr"))))
                    (str.in_re A1 (re.* (re.union (str.to_re "H") (str.to_re "Wl") (str.to_re "Wr") (str.to_re "Sl") (str.to_re "Sr"))))

                )
                (and
                    (Acc Y)
                    (= Y (str.++ "" A0 "Sl" "H" "Wl" "Wr" "Sr" A1))
                    (= X (str.++ "" A0 "E" "H" "Wl" "Wr" "Sr" A1))
                    (str.in_re A0 (re.* (re.union (str.to_re "H") (str.to_re "Wl") (str.to_re "Wr") (str.to_re "Sl") (str.to_re "Sr"))))
                    (str.in_re A1 (re.* (re.union (str.to_re "H") (str.to_re "Wl") (str.to_re "Wr") (str.to_re "Sl") (str.to_re "Sr"))))

                )
                (and
                    (Acc Y)
                    (= Y (str.++ "" A0 "Sl" "H" "Wl" "Wr" "Sr" A1))
                    (= X (str.++ "" A0 "E" "H" "Wl" "Wr" "Sr" A1))
                    (str.in_re A0 (re.* (re.union (str.to_re "H") (str.to_re "Wl") (str.to_re "Wr") (str.to_re "Sl") (str.to_re "Sr"))))
                    (str.in_re A1 (re.* (re.union (str.to_re "H") (str.to_re "Wl") (str.to_re "Wr") (str.to_re "Sl") (str.to_re "Sr"))))

                )
                (and
                    (Acc Y)
                    (= Y (str.++ "" A0 "Sl" "Sl" A1))
                    (= X (str.++ "" A0 "H" "Sl" A1))
                    (str.in_re A0 (re.* (re.union (str.to_re "H") (str.to_re "Wl") (str.to_re "Wr") (str.to_re "Sl") (str.to_re "Sr"))))
                    (str.in_re A1 (re.* (re.union (str.to_re "H") (str.to_re "Wl") (str.to_re "Wr") (str.to_re "Sl") (str.to_re "Sr"))))

                )
                (and
                    (Acc Y)
                    (= Y (str.++ "" "Sr" A0 "H" "Wl" "Wr" "Sl"))
                    (= X (str.++ "" "E" A0 "H" "Wl" "Wr" "Sl"))
                    (str.in_re A0 (re.* (re.union (str.to_re "H") (str.to_re "Wl") (str.to_re "Wr") (str.to_re "Sl") (str.to_re "Sr"))))

                )
                (and
                    (Acc Y)
                    (= Y (str.++ "" "Sr" A0 "H" "Wl" "Wr" "Sl"))
                    (= X (str.++ "" "E" A0 "H" "Wl" "Wr" "Sl"))
                    (str.in_re A0 (re.* (re.union (str.to_re "H") (str.to_re "Wl") (str.to_re "Wr") (str.to_re "Sl") (str.to_re "Sr"))))

                )
                (and
                    (Acc Y)
                    (= Y (str.++ "" "Sr" A0 "H" "Wl" "Wr" "Sl"))
                    (= X (str.++ "" "E" A0 "H" "Wl" "Wr" "Sl"))
                    (str.in_re A0 (re.* (re.union (str.to_re "H") (str.to_re "Wl") (str.to_re "Wr") (str.to_re "Sl") (str.to_re "Sr"))))

                )
                (and
                    (Acc Y)
                    (= Y (str.++ "" "Sr" A0 "H" "Wl" "Wr" "Sl"))
                    (= X (str.++ "" "E" A0 "H" "Wl" "Wr" "Sl"))
                    (str.in_re A0 (re.* (re.union (str.to_re "H") (str.to_re "Wl") (str.to_re "Wr") (str.to_re "Sl") (str.to_re "Sr"))))

                )
                (and
                    (Acc Y)
                    (= Y (str.++ "" "Sr" A0 "Sr"))
                    (= X (str.++ "" "H" A0 "Sr"))
                    (str.in_re A0 (re.* (re.union (str.to_re "H") (str.to_re "Wl") (str.to_re "Wr") (str.to_re "Sl") (str.to_re "Sr"))))

                )
                (and
                    (Acc Y)
                    (= Y (str.++ "" "H" "Wl" "Wr" "Sr" A0 "Sl"))
                    (= X (str.++ "" "H" "Wl" "Wr" "Sr" A0 "E"))
                    (str.in_re A0 (re.* (re.union (str.to_re "H") (str.to_re "Wl") (str.to_re "Wr") (str.to_re "Sl") (str.to_re "Sr"))))

                )
                (and
                    (Acc Y)
                    (= Y (str.++ "" "H" "Wl" "Wr" "Sr" A0 "Sl"))
                    (= X (str.++ "" "H" "Wl" "Wr" "Sr" A0 "E"))
                    (str.in_re A0 (re.* (re.union (str.to_re "H") (str.to_re "Wl") (str.to_re "Wr") (str.to_re "Sl") (str.to_re "Sr"))))

                )
                (and
                    (Acc Y)
                    (= Y (str.++ "" "H" "Wl" "Wr" "Sr" A0 "Sl"))
                    (= X (str.++ "" "H" "Wl" "Wr" "Sr" A0 "E"))
                    (str.in_re A0 (re.* (re.union (str.to_re "H") (str.to_re "Wl") (str.to_re "Wr") (str.to_re "Sl") (str.to_re "Sr"))))

                )
                (and
                    (Acc Y)
                    (= Y (str.++ "" "H" "Wl" "Wr" "Sr" A0 "Sl"))
                    (= X (str.++ "" "H" "Wl" "Wr" "Sr" A0 "E"))
                    (str.in_re A0 (re.* (re.union (str.to_re "H") (str.to_re "Wl") (str.to_re "Wr") (str.to_re "Sl") (str.to_re "Sr"))))

                )
                (and
                    (Acc Y)
                    (= Y (str.++ "" "Sl" A0 "Sl"))
                    (= X (str.++ "" "Sl" A0 "H"))
                    (str.in_re A0 (re.* (re.union (str.to_re "H") (str.to_re "Wl") (str.to_re "Wr") (str.to_re "Sl") (str.to_re "Sr"))))

                )
            )
            (Acc X)
        )
    )
)



(check-sat)