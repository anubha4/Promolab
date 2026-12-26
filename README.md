# PromoLab: Email Marketing Experiment Analysis

Do promotional emails actually increase visits, purchases and spending, or would customers have bought anyway?

## Data

Public Hillstrom email experiment: 64,000 customers randomly split into men's email (21,307), women's email (21,387) and no email (21,306).

## Tools

BigQuery (SQL), Python (pandas, SciPy, statsmodels), Google Colab

## Method

1. Loaded the data and checked for missing values (none).
2. Checked group balance on recency, past spend and share of new customers.
3. Compared visit rate, conversion rate and average spend per customer.
4. Tested rates with two-proportion z-tests and spend with Welch's t-test. Applied Holm correction to the email vs no-email tests.
5. Compared conversion across past-purchase groups, with Holm correction.

## Results

| Metric | No email | Men's email | Women's email |
|---|---|---|---|
| Visit rate | 10.62% | 18.28% | 15.14% |
| Conversion rate | 0.57% | 1.25% | 0.88% |
| Spend per customer | $0.65 | $1.42 | $1.08 |

- Both emails beat no email on all three metrics (adjusted p < 0.05).
- Men's email lift: +0.68 points conversion (95% CI 0.50 to 0.86), +$0.77 spend (95% CI 0.49 to 1.05).
- Women's email lift: +0.31 points conversion (95% CI 0.15 to 0.47), +$0.42 spend (95% CI 0.17 to 0.68).
- Men's email also beat women's email on all three metrics (p < 0.05, unadjusted). The evidence for spend was weakest (p = 0.03).

### Conversion by past purchase

| Group | Men's vs no email | Women's vs no email | Men's vs women's |
|---|---|---|---|
| Both | Significant | Not significant | Not significant |
| Men's only | Significant | Not significant | Significant, men's higher |
| Women's only | Significant | Significant | Not significant |

"Not significant" means the data cannot confirm a difference, not that there is none.

## Recommendation

Use the men's email as the default. It showed a significant conversion lift in all three past-purchase groups.

## Limitations

- Email costs and unsubscribes are not available, so profit cannot be measured.
- Segment results cover conversion only and are exploratory.
- This is a public historical dataset, not work done for a company.

## Status

Analysis complete. Dashboard in progress.
