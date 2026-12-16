# E-Commerce Sales & Customer Analysis (MySQL)

SQL analysis of ~100K orders from the Olist Brazilian e-commerce dataset
(2016–2018) to understand sales trends, customer retention and the effect
of delivery delays on customer satisfaction.

**Dataset:** [Olist Brazilian E-Commerce (Kaggle)](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)
![Database schema](schema.png)
**Tool:** MySQL 8 / MySQL Workbench

## Database
7 related tables: customers, orders, order_items, products, payments,
reviews, category_translation. See `schema.png`.

## Key Findings
1. **Growth:** Monthly revenue grew about 9x during 2017 (R$112K in Jan to
   R$988K in Nov), with a November peak.
2. **Categories:** The top 10 categories bring in about 62% of delivered
   revenue. health_beauty and watches_gifts lead.
3. **Retention:** Only 3% of customers (2,801 of 93,358) placed a second order.
4. **Delivery and ratings:** Late orders average 2.27 stars vs 4.29 for
   on-time orders. 62% of late-order reviews are 1-2 stars vs 9% on time.
5. **Regional delays:** Late-delivery rate ranges from 4.0% (PR) to 17.4% (MA).
   RJ and BA have the most late orders after SP.
6. **Segments:** Lapsed big spenders (22,047 customers, avg ~413 days since
   last order) represent R$5.15M, a major win-back opportunity.

## Recommendations
- Improve delivery performance in MA, CE, BA and RJ.
- Run win-back campaigns for lapsed high-spending customers.
- Test follow-up offers to turn first-time buyers into repeat customers.

## SQL Skills Used
Joins (INNER/LEFT), CTEs, window functions (DENSE_RANK, NTILE, SUM OVER),
CASE, GROUP BY / HAVING, COALESCE, date functions, foreign keys, data
cleaning during import (NULLIF).

## Notes
- Revenue = item price of delivered orders, excluding freight.
- Customers are identified by `customer_unique_id`.
- 2016 data is sparse, so it is excluded from trend comparisons.
- Segments are rule-based, and recency is measured from the last order in
  the dataset.
- Late = delivered date later than estimated date.
