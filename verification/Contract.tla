---- MODULE Contract ----
\* sync: 62e40ec3562827710df8a299e67b29bdb3609e3e
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@62e40ec
\* anchor accepted: verification/model.k:5@62e40ec
\* anchor post: verification/model.k:5@62e40ec
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {1,3,4}
Observed == {1,3,4}
PostOK == {1,2,3,4,5,6,7,8}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@62e40ec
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
