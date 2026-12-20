---- MODULE Contract ----
\* sync: 9ede3498de68f704d70e49c3e95c4acc9cf7cb94
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@9ede349
\* anchor accepted: verification/model.k:5@9ede349
\* anchor post: verification/model.k:5@9ede349
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {4,6,8}
Observed == {4,6,8}
PostOK == {1,2,3,4,5,6,7,8}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@9ede349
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
