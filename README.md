# PromoLab: Email Marketing Experiment Analysis

Do promotional emails actually increase visits, purchases and spending, or would customers have bought anyway?

## Dashboard

![PromoLab dashboard](images/dashboard.png)

[Live dashboard](https://datastudio.google.com/reporting/074bdbbd-911d-4d48-8cd2-7bebb5fb3f41)

## Data

Public Hillstrom email experiment: 64,000 customers randomly split into men's email (21,307), women's email (21,387) and no email (21,306).

Source: Kevin Hillstrom's MineThatData email analytics dataset, loaded with scikit-uplift's `fetch_hillstrom`.

## Tools

BigQuery (SQL), Python (pandas, SciPy, statsmodels), Google Colab, Data Studio

## Method

1. Loaded the data and checked for missing values (none).
2. Checked group balance on recency, past spend and share of new customers.
3. Compared visit rate, conversion rate and average spend per customer.
4. Tested rates with two-proportion z-tests and spend with Welch's t-test.
5. Applied Holm correction: across six tests for email vs no email, three for men's vs women's, and nine for the segment tests.

## Results

| Metric | No email | Men's email | Women's email |
|---|---|---|---|
| Visit rate | 10.62% | 18.28% | 15.14% |
| Conversion rate | 0.57% | 1.25% | 0.88% |
| Spend per customer | $0.65 | $1.42 | $1.08 |

### Holm-adjusted p-values

| Comparison | Visit | Conversion | Spend |
|---|---|---|---|
| Men's vs no email | < 0.001 | < 0.001 | < 0.001 |
| Women's vs no email | < 0.001 | < 0.001 | 0.0011 |
| Men's vs women's | < 0.001 | < 0.001 | 0.030 |

- Men's email lift: +0.68 points conversion (95% CI 0.50 to 0.86), +$0.77 spend (95% CI 0.49 to 1.05).
- Women's email lift: +0.31 points conversion (95% CI 0.15 to 0.47), +$0.42 spend (95% CI 0.17 to 0.68).
- Lifts are calculated from unrounded values. Confidence intervals are not adjusted for multiple testing.

### Conversion by past purchase

| Group | Men's vs no email | Women's vs no email | Men's vs women's |
|---|---|---|---|
| Both | Significant | Not significant | Not significant |
| Men's only | Significant | Not significant | Significant, men's higher |
| Women's only | Significant | Significant | Not significant |

"Not significant" means the data cannot confirm a difference, not that there is none.

## Recommendation

Use the men's email as the default. It led on visits, conversion and spend overall.

## Limitations

- Email costs and unsubscribes are not available, so profit cannot be measured.
- Segment tests cover conversion only and are exploratory.
- This is a public historical dataset, not work done for a company.

## Repository

- `sql/`: BigQuery queries and views
- `notebooks/`: data loading and statistical tests
- `images/`: dashboard screenshot
