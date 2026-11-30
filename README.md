# Dog-Human Matching

Matching adopters and dogs based on personality, using the Big Five personality traits for humans, American Kennel Club breed characteristics for dogs, and the Gale-Shapley stable matching algorithm.

## Questions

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

## Compatibility rules

### Human traits (Big Five)

| Trait | What it means |
|---|---|
| Extraversion | How sociable, outgoing and energetic a person is |
| Agreeableness | How warm, kind and cooperative a person is |
| Conscientiousness | How organised, disciplined and reliable a person is |
| Neuroticism | How easily a person feels anxious, stressed or upset |
| Openness | How curious and open to new experiences a person is (not used, see Notes) |

### Dog traits (AKC breed characteristics)

The AKC rates each breed from 1 to 5. Two of the traits used in the rules combine more than one AKC column.

| Trait used in the rules | How it is calculated | What it means |
|---|---|---|
| Energy | Average of *Energy Level* and *Playfulness Level* | How active and playful the dog is |
| Adaptability | *Adaptability Level* | How well the dog copes with change, new places and routines (used as a proxy for low anxiety) |
| Affection | *Affectionate With Family* | How much the dog seeks closeness and attention from its family |
| Sociability | *Openness To Strangers* | How comfortable the dog is with people it does not know |
| Demand | Average of *Mental Stimulation Needs* and (1 − *Trainability Level*) | How much effort the dog needs: high when it is hard to train and needs a lot of mental activity |

### Rules

All traits are rescaled to 0–1 before scoring (`h` = human trait, `d` = dog trait). Each rule returns a score between 0 (very poor match) and 1 (perfect match).

| # | Human trait | Dog trait | Formula | Why | Evidence |
|---|---|---|---|---|---|
| R1 | Extraversion | Energy | if `d > h`: `1 − (d − h)`; else `1 − 0.5 × (h − d)` | Active people suit active dogs. A dog with much more energy than its owner is one of the most common reasons dogs are returned to shelters, so this case is penalised twice as much as a dog that is calmer than its owner | Moderate (Turcsán et al., 2012; Salman et al., 1998) |
| R2 | Neuroticism | Adaptability | `1 − N × (1 − Adaptability)` | An anxious owner and a sensitive dog can make each other more stressed. A calm owner is fine with any dog, so only that combination is penalised | Moderate (Podberscek & Serpell, 1997; Sundman et al., 2019) |
| R3 | Agreeableness | Affection | `1 − abs(h − d)` | Warm, affectionate people tend to enjoy affectionate dogs; more reserved people may prefer a more independent dog | Weak–moderate (Turcsán et al., 2012; Gosling et al., 2003) |
| R4 | Extraversion | Sociability | `1 − abs(h − d)` | Sociable people meet others more often, so a dog that is comfortable with strangers fits their lifestyle | Weak–moderate (Turcsán et al., 2012) |
| R5 | Conscientiousness | Demand | `1 − (1 − C) × Demand` | A dog that is hard to train and needs a lot of mental activity requires a consistent, organised owner. An organised owner is fine with any dog, so only that combination is penalised | Weak (own hypothesis) |

### Two perspectives

If both sides ranked each other with the same score, there would be only one stable matching and the choice of proposer would never matter. In reality the adopter and the shelter care about different things, so each side uses its own rules:

| Perspective | Rules | Meaning |
|---|---|---|
| Adopter | R1, R3, R4 | What the adopter is looking for in a dog |
| Dog | R1, R2, R5 | What is best for the dog's welfare (the shelter's view) |

The **overall compatibility** used in the evaluation is the weighted average of all five rules.

### Weights

Initial weights are proportional to the strength of the evidence:

| R1 | R2 | R3 | R4 | R5 |
|---|---|---|---|---|
| 0.25 | 0.25 | 0.20 | 0.15 | 0.15 |

Within each perspective, the weights of its rules are rescaled to sum to 1. The sensitivity analysis tests equal weights and other variations.

### Notes

- Extraversion appears in two rules (R1 and R4), so it carries more weight than the other traits. This is a deliberate choice.
- Openness is not used: there is no evidence linking it to dog compatibility and no matching dog trait.

**Limitation:** the dog data describes breeds, not individual dogs, and there is no direct anxiety measure (Adaptability is used as a proxy).

### References

* Gosling, S. D., Kwan, V. S. Y. & John, O. P. (2003). A dog's got personality: A cross-species comparative approach to personality judgments in dogs and humans. *Journal of Personality and Social Psychology*, 85(6).

* Podberscek, A. L. & Serpell, J. A. (1997). Environmental influences on the expression of aggressive behaviour in English Cocker Spaniels. *Applied Animal Behaviour Science*, 52.

* Salman, M. D. et al. (1998). Human and animal factors related to relinquishment of dogs and cats in 12 selected animal shelters in the United States. *Journal of Applied Animal Welfare Science*, 1(3).

* Sundman, A.-S. et al. (2019). Long-term stress levels are synchronized in dogs and their owners. *Scientific Reports*, 9.

* Turcsán, B., Range, F., Virányi, Z., Miklósi, Á. & Kubinyi, E. (2012). Birds of a feather flock together? Perceived personality matching in owner–dog dyads. *Applied Animal Behaviour Science*, 140.

## Data

Raw files are not stored in this repository (the Big Five file is too large for GitHub). Download them into `data/raw/`:

| Dataset | File(s) | Source | Downloaded | License | Size |
|---|---|---|---|---|---|
| Big Five Personality Test (IPIP-FFM) | `data-final.csv`, `codebook.txt` | [Kaggle – tunguz](https://www.kaggle.com/datasets/tunguz/big-five-personality-test), originally from the [Open-Source Psychometrics Project](https://openpsychometrics.org/_rawdata/) | 2026-11-30 | No explicit license. The answers are anonymous and were published for research use | 1,015,341 responses |
| AKC dog breed traits | `breed_traits.csv`, `trait_description.csv` | [TidyTuesday 2022-02-01](https://github.com/rfordatascience/tidytuesday/tree/main/data/2022/2022-02-01), collected from the American Kennel Club website by [kkakey](https://github.com/kkakey/dog_traits_AKC) | 2026-11-30 | TidyTuesday repository: CC0 1.0. The ratings belong to the American Kennel Club and are used here for non-commercial, educational purposes | 195 breeds |

## Data cleaning

All cleaning is done in [`notebooks/01_eda.ipynb`](notebooks/01_eda.ipynb).

### Humans (Big Five)

Each person answered 50 questions on a 1–5 scale (10 per trait). Unreliable responses are removed step by step:

| Step | Why | Rows left | Removed |
|---|---|---|---|
| Raw data | | 1,015,341 | |
| Remove missing values | Rows with no answers | 1,013,558 | 1,783 |
| Remove unanswered questions (0) | Each score needs all 10 answers of its trait | 874,434 | 139,124 |
| Keep one response per IP address | Recommended by the dataset's codebook, to remove repeated submissions | 603,322 | 271,112 |
| Remove the same answer to all 50 questions | The person most likely did not read the questions | 602,591 | 731 |
| Remove tests finished in under 100 seconds | Less than 2 seconds per question is too fast to read and answer (my own threshold; the median time is 224 seconds) | **597,520** | 5,071 |

59% of the responses are kept. Then:
- **Reversed questions:** some questions point in the opposite direction of their trait (e.g. *"I don't talk a lot"* for extraversion). Their answers are flipped with `6 − x`, so that a high value always means "more of the trait". The check that every question correlates positively with its own score (all ≥ 0.44) confirms this was done correctly.
- **Neuroticism:** the dataset calls this trait *Emotional Stability*, but most of its questions describe anxiety, so the score measures neuroticism (high = more anxious).
- **Scores:** each trait is the average of its 10 answers, rescaled from 1–5 to 0–1.
- **Sample:** a random sample of 5,000 people (seed 42) is saved for clustering and matching. The full data is kept for the SQL analysis by country.

### Dogs (AKC breed traits)

| Step | Why | Breeds left |
|---|---|---|
| Raw data | | 195 |
| Fix breed names | 146 names contained invisible "non-breaking spaces" copied from the website, which make searches by name fail | 195 |
| Remove invalid ratings | "Plott Hounds" has 0 in every rating, outside the 1–5 scale | **194** |

The seven AKC columns used in the rules are rescaled from 1–5 to 0–1 and combined into the five dog traits described in [Compatibility rules](#dog-traits-akc-breed-characteristics).

### What the data shows

The two datasets were loaded into a SQLite database and explored with eight SQL queries (in [`sql/`](sql/)). The main findings:

- **The people are mostly from English-speaking countries:** half are from the US (49.8%) and the top four countries (US, UK, Canada, Australia) make up 68%. Differences between countries are small (average neuroticism between 0.48 and 0.58).
- **Most breeds are rated as very affectionate:** 68% of breeds have the maximum rating, so the affection rule (R3) separates dogs only weakly.
- **Energy and playfulness go together:** more energetic breeds are also more playful on average, which supports combining the two columns into one energy trait.
- **There are almost no calm breeds:** no breed has the lowest energy rating and only two have the second lowest. Very introverted adopters will tend to get lower scores on the energy rule (R1).
- **Many breeds look the same:** there are only 104 different trait combinations among 194 breeds, so adopters will often rank several dogs equally. The matching needs a rule to break these ties.
- **Anxious owners and demanding dogs are common:** 27.6% of people have high neuroticism and 29 breeds are both demanding and hard to train, so rules R2 and R5 will matter in the matching.

## How to run

_To be completed._

## Results

_To be completed (Phase 6)._

## Limitations

- **Breeds, not individual dogs:** every dog of the same breed gets the same profile, while real dogs vary a lot within a breed.
- **The people are not representative:** they took an online test in English, and half are from the US.
- **Self-reported personality:** the Big Five scores are what people say about themselves.
- **The AKC ratings are coarse and positive:** whole numbers from 1 to 5, with a ceiling effect on affection and almost no calm breeds.
- **No direct measure of anxiety in dogs:** adaptability is used instead.
- **The compatibility rules are hypotheses:** they are based on a few studies and, for R5, on my own reasoning. They are not a validated model of adoption success.
