## Questions

**Main question:** Does Gale-Shapley produce more compatible and more stable human–dog pairs than random matching or a first-come-first-served approach (each human picks the best available dog)?

**Secondary questions:**
1. Does it matter who proposes, humans or dogs?
2. Do the conclusions hold when the weights of the compatibility rules change?

**Expected results (written before looking at the data):**
- Gale-Shapley has zero unstable pairs by construction; the question is how many unstable pairs the other methods produce.
- First-come-first-served will have high compatibility for early humans and low for late ones, with more "at-risk" pairs than Gale-Shapley.
- The proposing side gets pairs higher on its own preference lists.

**Design decision:** the dog dataset has one row per breed (~195). Each simulation samples the same number of humans, and the simulation is repeated 100 times with fixed seeds.

## Compatibility rules

Each rule returns a score between 0 and 1. The final compatibility is the weighted average of the rules.

| # | Human trait | Dog trait | Logic | Evidence |
|---|---|---|---|---|
| R1 | Extraversion | Energy, Playfulness | Similarity | Moderate (Turcsán et al., 2012; Salman et al., 1998) |
| R2 | Neuroticism | Adaptability | High neuroticism penalises low-adaptability dogs | Moderate (Podberscek & Serpell, 1997; Sundman et al., 2019) |
| R3 | Agreeableness | Affectionate with family | Similarity | Weak–moderate (Turcsán et al., 2012; Gosling et al., 2003) |
| R4 | Extraversion | Openness to strangers | Similarity | Weak–moderate (Turcsán et al., 2012) |
| R5 | Conscientiousness | Trainability, Mental stimulation needs | Low conscientiousness penalises demanding dogs | Weak (own hypothesis) |

**Limitation:** the dog data describes breeds, not individual dogs, and there is no direct anxiety measure (Adaptability is used as a proxy).

### References

* Gosling, Kwan & John (2003). A dog's got personality. Journal of Personality and Social Psychology, 85(6).

*Podberscek & Serpell (1997). Associação entre agressividade em cocker spaniels ingleses e a personalidade dos donos. Applied Animal Behaviour Science, 52.

*Salman et al. (1998). Human and animal factors related to relinquishment of dogs and cats in 12 selected animal shelters. Journal of Applied Animal Welfare Science, 1(3).

*Sundman et al. (2019). Long-term stress levels are synchronized in dogs and their owners. Scientific Reports, 9.

*Turcsán, Range, Virányi, Miklósi & Kubinyi (2012). Birds of a feather flock together? Perceived personality matching in owner–dog dyads. Applied Animal Behaviour Science, 140.