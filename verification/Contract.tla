---- MODULE Contract ----
\* sync: f731b7daa21811f0bff2a0a85b3a116379e2e5b9
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@f731b7d
\* anchor accepted: verification/model.k:5@f731b7d
\* anchor post: verification/model.k:5@f731b7d
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {4,6,8}
Observed == {4,6,8}
PostOK == {1,2,3,4,5,6,7,8}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@f731b7d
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
