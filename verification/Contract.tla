---- MODULE Contract ----
\* sync: 3dd839fe44fbf3da27266fc936697cf6c39c5147
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@3dd839f
\* anchor accepted: verification/model.k:5@3dd839f
\* anchor post: verification/model.k:5@3dd839f
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {18,20,22,24,26,28,33}
Observed == {18,20,22,24,26,28,33}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@3dd839f
Evaluate == /\ sample = 0
            /\ \E i \in 1..Cases :
                /\ sample' = i
                /\ accepted' = (i \in Observed)
                /\ post' = (i \in PostOK)
\* anchor Done: model-only — terminal observation
Done == /\ sample > 0
        /\ UNCHANGED vars
Next == Evaluate \/ Done
ContractHolds == (sample = 0) \/ ((accepted = (sample \in Expected)) /\ post)
====
