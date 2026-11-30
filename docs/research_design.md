# Research design

[← Back to README](../README.md)

**Main question:** Can a matching algorithm pair adopters with dogs that suit their personality better than the usual "first come, first served" adoption, and reduce the number of poor matches that could lead to a dog being returned?

I compare three methods:
- **Gale-Shapley:** a stable matching algorithm. Adopters and dogs each rank the other side, and the algorithm guarantees that no adopter and dog would both rather be with each other than with the partner they were given.
- **First come, first served:** adopters arrive one at a time and each takes the best dog still available. The dog's side is ignored.
- **Random:** pairs are assigned at random (baseline).

**Secondary questions:**
1. Does it matter who proposes, adopters or dogs?
2. Do the conclusions hold when the weights of the compatibility rules change?

**Expected results (written before looking at the data):**
- Gale-Shapley has zero unstable pairs by construction; the question is how many unstable pairs the other methods produce.
- First come, first served will give high compatibility to early adopters and low compatibility to late ones, with more "at-risk" pairs than Gale-Shapley.
- Because adopters and dogs rank each other with different criteria, the proposing side will get partners higher on its own preference list.

**Design decision:** the dog dataset has one row per breed (194 after cleaning). Each simulation samples the same number of humans, and the simulation is repeated 100 times with fixed seeds.
