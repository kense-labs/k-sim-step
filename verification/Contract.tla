---- MODULE Contract ----
\* sync: c2bbcdf287b7bc1c139f39169f59d30a57e8fbc5
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@c2bbcdf
\* anchor accepted: verification/model.k:5@c2bbcdf
\* anchor post: verification/model.k:5@c2bbcdf
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {4,6,8}
Observed == {4,6,8}
PostOK == {1,2,3,4,5,6,7,8}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@c2bbcdf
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
