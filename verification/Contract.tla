---- MODULE Contract ----
\* sync: de73aabee5eb2671cd38076a3d87d08b9fb61cad
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@de73aab
\* anchor accepted: verification/model.k:5@de73aab
\* anchor post: verification/model.k:5@de73aab
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {10,11,14,15}
Observed == {10,11,14,15}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@de73aab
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
