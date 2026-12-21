---- MODULE Contract ----
\* sync: 7629f0b3a7f24944b4a8714c6e950a60b6a63c58
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@7629f0b
\* anchor accepted: verification/model.k:5@7629f0b
\* anchor post: verification/model.k:5@7629f0b
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {1,3,4}
Observed == {1,3,4}
PostOK == {1,2,3,4,5,6,7,8}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@7629f0b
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
