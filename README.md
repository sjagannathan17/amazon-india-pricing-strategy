# Beyond the Discount

**A competitive pricing and promotional-budget framework for Amazon India**, built on ~550K product listings and benchmarked against Flipkart.

[Read the full report](https://sjagannathan17.github.io/amazon-india-pricing-strategy/reports/final-report.html) · [Slide deck (PDF)](presentation/presentation.pdf)

> Amazon India runs an average discount of ~51% across its catalog, but hit rates vary by **5x** across categories (from <5% in Men's Clothing to ~23% in TV/Audio/Cameras). Discount depth alone is clearly not the whole story. This project unpacks where promotional spend actually moves the needle and where it's likely being wasted.

![Strategic Pricing Quadrant: Amazon vs. Flipkart](docs/images/strategic-pricing-quadrant.png)

*The headline output: a 2x2 strategic-pricing quadrant. X-axis is Amazon's average discount advantage over Flipkart per category; Y-axis is the modeled engagement lift from that competitive pricing. Each circle is one main category, sized by SKU count. The four cells map to four distinct PM playbooks — Winning on Price, Wasted Spend, Untapped Opportunity, and Non-Price Play.*

**Author:** Srinidhi Jagannathan — aspiring Product Manager
[LinkedIn](https://www.linkedin.com/in/srinidhi-jagannathan-876998385/) · [GitHub](https://github.com/sjagannathan17)

**Course:** MKTG 2505 — Data Marketing with R
**Team:** Group 5 (see [Acknowledgments](#acknowledgments))

---

## TL;DR

Amazon India and Flipkart together control the bulk of Indian e-commerce, and discounting is one of the largest controllable cost levers for both. Using the public Amazon India SKU dataset and a Flipkart benchmark, this project builds three product-relevant artifacts:

- **A category-segmentation framework** that groups sub-categories into three discount-strategy clusters using K-means on price, rating, and discount features.
- **A hit-prediction scoring model** (logistic regression) that flags products with high "hit" potential — top decile by review volume — using only features visible at listing time (price, category, title text).
- **A strategic pricing 2x2 quadrant** that maps each main category to one of four actions (protect, reallocate, investigate, or invest in non-price levers) based on the *discount gap* vs. Flipkart and its association with engagement.

The headline finding: a **competitive discount advantage over Flipkart lifts engagement in fashion and accessories but is associated with *lower* engagement in electronics, appliances, beauty, toys, and grocery** — likely because strong products in those categories compete on Prime, brand trust, and fulfillment, not price. That's an actionable signal for promotional budget reallocation.

---

## The business problem

Amazon India spends a meaningful share of its category-marketing budget on discounts. The catalog-level numbers look uniform — most categories cluster between 40% and 60% off — but the underlying outcomes don't. Some categories with deep discounts attract very few reviews; others with modest discounts dominate the engagement leaderboard. So the practical question for a PM owning a category or promotions is:

> *Where does an extra dollar of discount actually buy us engagement and growth, and where is it pure margin erosion?*

The dataset alone doesn't answer this. Discount depth and engagement are confounded by category dynamics, competitive context, and product quality. This project frames the question as a competitive-pricing problem and brings in Flipkart, Amazon India's primary competitor, as a benchmark.

---

## What I built

### 1. Category segmentation — *who responds to what?*
**File:** [`analysis/02-final-analysis.Rmd`](analysis/02-final-analysis.Rmd) — Section 6 (Q1)

K-means clustering on standardized sub-category features (median price, average rating, average discount rate, hit rate) produces three actionable clusters:

- **Cluster 1 — Heavy discounters with low engagement.** Fashion-heavy. Discount budgets here likely have low marginal return; recommend step-down experiments and shifting spend to non-price levers.
- **Cluster 2 — Premium, low-volume.** High price, moderate discount. Use selective event-driven promotions only.
- **Cluster 3 — Engagement winners.** Electronics, toys, beauty. Maintain current discount levels; protect the share-of-voice through Prime and search ranking.

### 2. Hit-prediction scoring model — *can we tell early?*
**File:** [`analysis/02-final-analysis.Rmd`](analysis/02-final-analysis.Rmd) — Sections 7–8 (Q2)

A logistic regression predicts whether a product will become a "hit" (top 10% by review count) using only features observable at listing time:

- price and discount rate
- main category
- title-level features (word count, value-cue vs. premium-cue keywords, sentiment)

This is positioned as an **early product scoring tool**: a search-ranking and merchandising team could use the model output to surface promising new products for featured placement *before* they accumulate organic reviews. The model is associative, not causal, and is held out and evaluated on a separate test set with ROC/AUC reporting.

### 3. Competitive pricing analysis — *where is the gap actually paying off?*
**File:** [`analysis/02-final-analysis.Rmd`](analysis/02-final-analysis.Rmd) — Section 9 (Q3)

For each main category, I compute a `discount_gap = Amazon avg discount − Flipkart avg discount`. Positive = Amazon is cheaper than its main competitor; negative = leaving price advantage on the table. I then estimate how this gap relates to engagement (number of reviews), with three layers of robustness:

| Step | What it does | Why it matters |
|---|---|---|
| OLS with category interactions | Headline elasticity per category | Interpretable, easy to communicate |
| Negative Binomial regression | Robustness check for the heavy-tailed review count | Confirms direction where OLS could be misleading |
| Propensity Score Matching | Quasi-experimental control on price/rating/category | Reduces selection bias on observables |

The output is a **strategic pricing quadrant**: total effect (positive vs. negative) on the y-axis, median discount gap on the x-axis. Each main category lands in one of four cells, each with a different recommended action.

---

## Three strategic recommendations

Pulled from Section 10.1 of the final report:

1. **Reallocate promotional spend by cluster.** Cluster 1 sub-categories (heavy fashion discounting, low engagement) should run discount step-down A/B tests and redirect budget to advertising, listing optimization, and bundling. Maintain Cluster 3; use selective event promos for Cluster 2.
2. **Use the hit-prediction model as an early product scoring tool.** Rank new products by hit probability and prioritize the top scorers for featured placement and promotional investment, especially in high-return categories (electronics, toys, beauty).
3. **Differentiate competitive pricing strategy by category.** Protect price competitiveness in fashion and accessories where discount gap *does* lift engagement. Shift resources to non-price differentiation (Prime, brand trust, fulfillment) in electronics, appliances, beauty, toys, and grocery, where deeper discounts correlate with *lower* engagement — likely a selection effect, not a causal one.

---

## Methods at a glance

| Stage | Technique | Where |
|---|---|---|
| Data cleaning | Outlier capping at p99, INR→USD conversion, missing-value treatment | Section 2 |
| EDA | Distributions, category-level summaries, discount/engagement curves | Section 3 |
| External data | Flipkart category mapping for competitive benchmarking | Section 5 |
| Q1 — Segmentation | K-means clustering on standardized features | Section 6 |
| Q2 — Classification | Logistic regression with title-text features, train/test split, ROC/AUC | Sections 7–8 |
| Q3 — Pricing | OLS with category interactions, Negative Binomial, Propensity Score Matching | Section 9 |
| Synthesis | Strategic pricing 2x2 quadrant, three recommendations | Section 10 |

Tech stack: R, `tidyverse`, `caret`, `MatchIt`, `MASS::glm.nb`, `tidytext`, `kableExtra`.

---

## How to view the results

- **Live report (recommended):** [https://sjagannathan17.github.io/amazon-india-pricing-strategy/reports/final-report.html](https://sjagannathan17.github.io/amazon-india-pricing-strategy/reports/final-report.html) — full narrative with all code, charts, and commentary, served via GitHub Pages.
- **Slide deck:** [`presentation/presentation.pdf`](presentation/presentation.pdf)
- **Phase-1 EDA writeup:** [`reports/eda-phase1.pdf`](reports/eda-phase1.pdf)
- **Source Rmds:** [`analysis/02-final-analysis.Rmd`](analysis/02-final-analysis.Rmd) (final) and [`analysis/01-eda.Rmd`](analysis/01-eda.Rmd) (phase 1)
- **Local copy of the HTML:** [`reports/final-report.html`](reports/final-report.html) — open in any browser if cloning the repo offline.

---

## Repo structure

```
.
├── README.md
├── LICENSE
├── .gitignore
├── reports/
│   ├── final-report.html      # main deliverable, the full narrative
│   └── eda-phase1.pdf
├── analysis/
│   ├── 01-eda.Rmd
│   └── 02-final-analysis.Rmd
├── presentation/
│   ├── presentation.pdf
│   └── presentation.pptx
├── data/
│   ├── README.md              # Kaggle download links and reproducibility notes
│   └── samples/               # 10K Amazon + 5K Flipkart sampled rows
├── scripts/
│   └── build-samples.R        # how the samples were generated
├── docs/
│   └── images/                # chart assets used in this README
└── archive/                   # intermediate drafts (v2–v5, question-specific Rmds)
```

The two raw CSVs (~226 MB combined) are excluded via `.gitignore`. See [`data/README.md`](data/README.md) for download and reproduction instructions.

---

## Limitations and what I'd do next

The work is honest about its boundaries — important for a PM portfolio:

- **Cross-sectional data.** No time dimension, so seasonality, lifecycle effects, and competitive dynamics over time can't be modeled. Findings are a snapshot.
- **Engagement proxy, not sales.** Number of ratings is a reasonable proxy for engagement and traffic, but review propensity varies by category and price point. Two products with the same review count may have very different real sales.
- **Associative, not causal.** OLS R² is modest (~0.12 in the final model), meaning ~88% of variation is unexplained by the variables we have. Missing drivers include ad spend, search ranking position, fulfillment method, Prime eligibility, seller reputation, and product age.
- **Category-level competitive benchmark.** `discount_gap` is computed at the main-category level (not SKU-level), so it's a coarse competitive signal.

**Next steps I'd push for if this were a live PM project:**

1. **Run controlled discount A/B tests** in 2–3 sub-categories where the model predicts the largest budget waste, to convert association into causation.
2. **SKU-level cross-platform matching** via product text mining, replacing the manual category bridge with a precise per-product competitive benchmark.
3. **Add longitudinal data** (time-stamped sales and pricing) for seasonality and lifecycle modeling.
4. **Bring in ads-spend, search-rank, and fulfillment data** to substantially raise model R² and disentangle pricing effects from non-price drivers.

---

## Acknowledgments

This was a team project for **MKTG 2505 — Data Marketing with R**. Full credit to the team:

- Jennifer Sun
- **Srinidhi Jagannathan** (this repo's maintainer)
- Yaqing He (Rachel)
- Yi Zhang

The R code, charts, written analysis, and recommendations in `analysis/` and `reports/` are joint work. The framing of this README — translating the technical work into product-management language — is mine.
