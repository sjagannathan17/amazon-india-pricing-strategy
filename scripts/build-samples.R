# build-samples.R
#
# Generates small, reproducible samples of the two raw datasets so that anyone
# cloning the repo can inspect the data structure and run the early sections
# of the analysis without downloading the full ~226 MB of CSVs from Kaggle.
#
# Inputs (must be placed in data/ — see data/README.md for download links):
#   - data/Amazon-Products.csv                  (~188 MB, ~550K rows)
#   - data/flipkart_com-ecommerce_sample.csv    (~38 MB,   ~20K rows)
#
# Outputs (committed to the repo):
#   - data/samples/amazon_sample_10k.csv
#   - data/samples/flipkart_sample_5k.csv
#
# Run from the repo root:
#   Rscript scripts/build-samples.R

set.seed(42)

amazon_in  <- file.path("data", "Amazon-Products.csv")
flipkart_in <- file.path("data", "flipkart_com-ecommerce_sample.csv")
out_dir    <- file.path("data", "samples")
dir.create(out_dir, showWarnings = FALSE, recursive = TRUE)

stopifnot(file.exists(amazon_in), file.exists(flipkart_in))

cat("Reading Amazon-Products.csv ... ")
amazon <- read.csv(amazon_in, stringsAsFactors = FALSE)
cat(nrow(amazon), "rows\n")

cat("Reading flipkart_com-ecommerce_sample.csv ... ")
flipkart <- read.csv(flipkart_in, stringsAsFactors = FALSE)
cat(nrow(flipkart), "rows\n")

amazon_sample <- amazon[sample(nrow(amazon), min(10000, nrow(amazon))), ]
flipkart_sample <- flipkart[sample(nrow(flipkart), min(5000, nrow(flipkart))), ]

write.csv(amazon_sample,
          file.path(out_dir, "amazon_sample_10k.csv"),
          row.names = FALSE)
write.csv(flipkart_sample,
          file.path(out_dir, "flipkart_sample_5k.csv"),
          row.names = FALSE)

cat("Wrote",
    file.path(out_dir, "amazon_sample_10k.csv"),
    "and",
    file.path(out_dir, "flipkart_sample_5k.csv"),
    "\n")
