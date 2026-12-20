---- MODULE Contract ----
\* sync: f8a76cebcc24d3f606af53fa9f5ae4809eb78bef
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@f8a76ce
\* anchor accepted: verification/model.k:5@f8a76ce
\* anchor post: verification/model.k:5@f8a76ce
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {2,3,4,9,10,11,12}
Observed == {2,3,4,9,10,11,12}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@f8a76ce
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
