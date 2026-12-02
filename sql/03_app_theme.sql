-- App x theme: what share of each app's reviews mention each theme?
WITH app_totals AS (
    SELECT app_name, COUNT(*) AS app_reviews, ROUND(AVG(score), 2) AS app_avg_rating
    FROM reviews
    GROUP BY app_name
)
SELECT
    t.app_name,
    t.theme,
    COUNT(*)                                       AS mentions,
    ROUND(100.0 * COUNT(*) / a.app_reviews, 1)     AS pct_of_app_reviews,
    ROUND(AVG(t.score), 2)                         AS avg_rating_mentioned,
    a.app_avg_rating
FROM theme_long t
JOIN app_totals a ON a.app_name = t.app_name
GROUP BY t.app_name, t.theme, a.app_reviews, a.app_avg_rating
ORDER BY t.app_name, pct_of_app_reviews DESC;
