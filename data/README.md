# Data

The full raw datasets are not committed to this repository. The primary Amazon CSV (~188 MB) exceeds GitHub's 100 MB per-file limit, and committing both raw files would bloat the repo.

## What's in this folder

```
data/
├── README.md                 (this file)
├── Amazon-Products.csv       (gitignored — download below)
├── flipkart_com-ecommerce_sample.csv   (gitignored — download below)
└── samples/
    ├── amazon_sample_10k.csv   (10,000-row random sample, ~3.4 MB)
    └── flipkart_sample_5k.csv  (5,000-row random sample, ~9.3 MB)
```

The samples are committed so anyone can clone the repo and immediately inspect the schema, run the EDA chunks, and trace the analysis without downloading the full data.

## Sources

| Dataset | Description | Link |
|---|---|---|
| Amazon Products (India) | ~550K Amazon India SKU listings with name, category, ratings, prices | [Kaggle: Amazon Products](https://www.kaggle.com/datasets/lokeshparab/amazon-products-dataset) |
| Flipkart Products | ~20K Flipkart product listings used as the competitive pricing benchmark | [Kaggle: Flipkart Products](https://www.kaggle.com/datasets/PromptCloudHQ/flipkart-products) |

## Reproducing the full analysis

1. Download both CSVs from the Kaggle links above.
2. Place them in this `data/` directory with the exact filenames `Amazon-Products.csv` and `flipkart_com-ecommerce_sample.csv`.
3. Open `analysis/02-final-analysis.Rmd` in RStudio (or run with `rmarkdown::render()`) — the Rmd reads the CSVs from this folder by default.

## Regenerating the sample files

```bash
Rscript scripts/build-samples.R
```

This re-runs the random sampling (seeded for reproducibility) and overwrites the files in `data/samples/`.

## Schema (Amazon primary dataset)

| Field | Description |
|---|---|
| `name` | Product title |
| `main_category` | Primary product category |
| `sub_category` | Secondary product classification |
| `ratings` | Average customer rating (0–5 stars) |
| `no_of_ratings` | Total number of customer reviews |
| `discount_price` | Current selling price (INR) |
| `actual_price` | Original listed price (INR) |
| `image` | Product image URL |
| `link` | Product page URL |

Prices are in Indian Rupees (INR); the analysis converts them to USD at a fixed reference rate of 1 USD ≈ 83.33 INR for readability.
