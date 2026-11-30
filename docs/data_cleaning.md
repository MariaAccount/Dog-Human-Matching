# Data cleaning and exploration

[← Back to README](../README.md)

All cleaning is done in [`notebooks/01_eda.ipynb`](../notebooks/01_eda.ipynb).

## Humans (Big Five)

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

## Dogs (AKC breed traits)

| Step | Why | Breeds left |
|---|---|---|
| Raw data | | 195 |
| Fix breed names | 146 names contained invisible "non-breaking spaces" copied from the website, which make searches by name fail | 195 |
| Remove invalid ratings | "Plott Hounds" has 0 in every rating, outside the 1–5 scale | **194** |

The seven AKC columns used in the rules are rescaled from 1–5 to 0–1 and combined into the five dog traits described in [Compatibility rules](compatibility_rules.md#dog-traits-akc-breed-characteristics).

## What the data shows

The two datasets were loaded into a SQLite database and explored with eight SQL queries (in [`sql/`](../sql/)). The main findings:

- **The people are mostly from English-speaking countries:** half are from the US (49.8%) and the top four countries (US, UK, Canada, Australia) make up 68%. Differences between countries are small (average neuroticism between 0.48 and 0.58).
- **Most breeds are rated as very affectionate:** 68% of breeds have the maximum rating, so the affection rule (R3) separates dogs only weakly.
- **Energy and playfulness go together:** more energetic breeds are also more playful on average, which supports combining the two columns into one energy trait.
- **There are almost no calm breeds:** no breed has the lowest energy rating and only two have the second lowest. Very introverted adopters will tend to get lower scores on the energy rule (R1).
- **Many breeds look the same:** there are only 104 different trait combinations among 194 breeds, so adopters will often rank several dogs equally. The matching needs a rule to break these ties.
- **Anxious owners and demanding dogs are common:** 27.6% of people have high neuroticism and 29 breeds are both demanding and hard to train, so rules R2 and R5 will matter in the matching.
