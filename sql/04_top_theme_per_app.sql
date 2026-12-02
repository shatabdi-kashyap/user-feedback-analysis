-- The top 2 themes for each app
WITH app_theme AS (
    SELECT t.app_name, t.theme, COUNT(*) AS mentions
    FROM theme_long t
    GROUP BY t.app_name, t.theme
),
ranked AS (
    SELECT app_name, theme, mentions,
           ROW_NUMBER() OVER (PARTITION BY app_name ORDER BY mentions DESC) AS rnk
    FROM app_theme
)
SELECT app_name, rnk AS rank, theme, mentions
FROM ranked
WHERE rnk <= 2
ORDER BY app_name, rnk;
