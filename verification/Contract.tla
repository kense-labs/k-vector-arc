---- MODULE Contract ----
\* sync: 28cb3ffe99de6432feaa1fc1cfd346b460130e2c
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@28cb3ff
\* anchor accepted: verification/model.k:5@28cb3ff
\* anchor post: verification/model.k:5@28cb3ff
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {7,8,9}
Observed == {7,8,9}
PostOK == {1,2,3,4,5,6,7,8,9,10}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@28cb3ff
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
