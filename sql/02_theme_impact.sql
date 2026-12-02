-- Theme impact: how common, and how much lower are ratings when the theme is mentioned?
WITH totals AS (
    SELECT COUNT(*) AS n_all, SUM(score) AS sum_all FROM reviews
),
negatives AS (
    SELECT COUNT(*) AS n_neg FROM reviews WHERE score <= 2
)
SELECT
    t.theme,
    COUNT(*)                                                        AS reviews,
    ROUND(100.0 * COUNT(*) / tot.n_all, 1)                          AS share_of_all_pct,
    ROUND(100.0 * SUM(CASE WHEN t.score <= 2 THEN 1 ELSE 0 END) / neg.n_neg, 1) AS share_of_negative_pct,
    ROUND(AVG(t.score), 2)                                          AS avg_rating_mentioned,
    ROUND((tot.sum_all - SUM(t.score)) * 1.0 / (tot.n_all - COUNT(*)), 2) AS avg_rating_not_mentioned
FROM theme_long t
CROSS JOIN totals tot
CROSS JOIN negatives neg
GROUP BY t.theme, tot.n_all, tot.sum_all, neg.n_neg
ORDER BY avg_rating_mentioned;
