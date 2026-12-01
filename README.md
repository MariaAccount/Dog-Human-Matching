# Dog-Human Matching

Can a matching algorithm pair adopters with dogs that suit their personality better than the usual "first come, first served" adoption, and reduce the number of poor matches that could lead to a dog being returned?

This project scores how well each adopter fits each dog breed, using the Big Five personality traits for people and American Kennel Club (AKC) ratings for dogs. It then compares three ways of pairing them.

**Status:** in progress. Data cleaning and SQL analysis are complete; the matching model is in development.

## Project status

| Phase | What I did / will do | Tools | Status |
|---|---|---|---|
| 0. Setup | Repository, folder structure and Python environment | Git, GitHub, conda | Done |
| 1. Research design | Defined the question and five compatibility rules based on published studies | | Done |
| 2. Data | Collected two public datasets and documented sources and licenses | | Done |
| 3. Cleaning and exploration | Cleaned 1M+ survey responses and 195 dog breeds; explored both with 8 SQL queries | Python (pandas), SQL (SQLite), Jupyter | Done |
| 4. Clustering | Group adopters and dogs into personality profiles | scikit-learn | Next |
| 5. Matching | Compatibility scores and three matching methods, with unit tests | Python, pytest | Planned |
| 6. Evaluation | Compare the methods over 100 simulations and test different rule weights | pandas, Matplotlib, seaborn | Planned |
| 7. Dashboard | Interactive summary of the results | Power BI | Planned |
| 8. Automation | Run the tests automatically on every change | GitHub Actions | Planned |

## Findings so far

- **Data quality:** 41% of the raw survey responses were unreliable and removed. The biggest issue was repeated submissions from the same IP address (271,112 responses).
- **The people are not representative:** half are from the US, and the top four countries are all English-speaking.
- **The breed data has limits:** 68% of breeds have the maximum affection rating and almost no breed is calm, so very introverted adopters will have fewer good options.
- **Many breeds look the same:** only 104 different trait combinations among 194 breeds, so the matching needs a rule to break ties.

Final results will be added after the evaluation (Phase 6).

## Approach

**1. Score every adopter–dog pair.** Five rules link a personality trait to a dog trait. Each rule gives a score from 0 (poor match) to 1 (good match):

| Rule | Adopter | Dog | Idea |
|---|---|---|---|
| R1 | Extraversion | Energy | Active people suit active dogs; a dog with much more energy than its owner is penalised most |
| R2 | Neuroticism | Adaptability | An anxious owner and a sensitive dog can stress each other |
| R3 | Agreeableness | Affection | Warm people tend to enjoy affectionate dogs |
| R4 | Extraversion | Sociability | Sociable people suit dogs that are comfortable with strangers |
| R5 | Conscientiousness | Demand | Dogs that are hard to train need an organised owner |

Adopters and dogs rank each other with different rules: the adopter looks at what they want in a dog (R1, R3, R4), and the dog's side looks at its welfare (R1, R2, R5).

**2. Compare three ways of pairing adopters and dogs:**
- **Gale-Shapley:** both sides rank each other, and the algorithm guarantees that no adopter and dog would both rather be with each other than with the partner they were given.
- **First come, first served:** adopters arrive one at a time and each takes the best dog still available.
- **Random:** a baseline.

Each simulation is repeated 100 times with fixed seeds.

More detail:
- [Research design](docs/research_design.md): questions, methods and the results expected before looking at the data.
- [Compatibility rules](docs/compatibility_rules.md): formulas, evidence, weights and references.
- [Data cleaning and exploration](docs/data_cleaning.md): cleaning steps and the findings of the SQL analysis.

## Data

Raw files are not stored in this repository (the Big Five file is too large for GitHub). Download them into `data/raw/`:

| Dataset | File(s) | Source | Downloaded | License | Size |
|---|---|---|---|---|---|
| Big Five Personality Test (IPIP-FFM) | `data-final.csv`, `codebook.txt` | [Kaggle – tunguz](https://www.kaggle.com/datasets/tunguz/big-five-personality-test), originally from the [Open-Source Psychometrics Project](https://openpsychometrics.org/_rawdata/) | 2026-11-30 | No explicit license. The answers are anonymous and were published for research use | 1,015,341 responses |
| AKC dog breed traits | `breed_traits.csv`, `trait_description.csv` | [TidyTuesday 2022-02-01](https://github.com/rfordatascience/tidytuesday/tree/main/data/2022/2022-02-01), collected from the American Kennel Club website by [kkakey](https://github.com/kkakey/dog_traits_AKC) | 2026-11-30 | TidyTuesday repository: CC0 1.0. The ratings belong to the American Kennel Club and are used here for non-commercial, educational purposes | 195 breeds |

After cleaning, **597,520 people** and **194 breeds** remain. Data was explored with [SQL queries](sql/) on a SQLite database. See [Data cleaning and exploration](docs/data_cleaning.md).

## Project structure

```
├── data/
│   ├── raw/            # original files (not on GitHub)
│   └── processed/      # cleaned data
├── docs/               # detailed documentation
├── notebooks/          # 01 cleaning and EDA, 02 clustering, 03 matching
├── sql/                # SQL queries used in the EDA
├── src/                # compatibility scores and matching algorithms
├── tests/              # unit tests (pytest)
└── dashboard/          # Power BI dashboard
```

## How to run

_To be completed._

## Limitations

- **Breeds, not individual dogs:** every dog of the same breed gets the same profile, while real dogs vary a lot within a breed.
- **The people are not representative:** they took an online test in English, and half are from the US.
- **Self-reported personality:** the Big Five scores are what people say about themselves.
- **The AKC ratings are coarse and positive:** whole numbers from 1 to 5, with a ceiling effect on affection and almost no calm breeds.
- **No direct measure of anxiety in dogs:** adaptability is used instead.
- **The compatibility rules are hypotheses:** they are based on a few studies and, for R5, on my own reasoning. They are not a validated model of adoption success.

## Tools

- **Used so far:** Python (pandas, NumPy), SQL (SQLite), Jupyter, Git and GitHub, conda.
- **Planned:** scikit-learn, Matplotlib, seaborn, pytest, Power BI, GitHub Actions.
