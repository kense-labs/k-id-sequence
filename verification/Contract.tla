---- MODULE Contract ----
\* sync: c4eae8edbb4a15ea7d6adf79925be8449014aed8
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@c4eae8e
\* anchor accepted: verification/model.k:5@c4eae8e
\* anchor post: verification/model.k:5@c4eae8e
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {2,3,4,5,7,8,9,12,13,17,26}
Observed == {2,3,4,5,7,8,9,12,13,17,26}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@c4eae8e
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
