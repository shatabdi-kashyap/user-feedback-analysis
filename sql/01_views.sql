-- Views used by all other queries (run from the notebooks folder)
CREATE OR REPLACE VIEW reviews AS
SELECT * FROM read_csv_auto('../data/processed/feedback_themed.csv');

-- One row per review-theme mention (a review with 2 themes appears twice)
CREATE OR REPLACE VIEW theme_long AS
SELECT review_id, app_name, score, TU_count, 'Bugs and crashes' AS theme FROM reviews WHERE "Bugs and crashes"
UNION ALL
SELECT review_id, app_name, score, TU_count, 'Updates and redesigns' AS theme FROM reviews WHERE "Updates and redesigns"
UNION ALL
SELECT review_id, app_name, score, TU_count, 'Slow, loading and connectivity' AS theme FROM reviews WHERE "Slow, loading and connectivity"
UNION ALL
SELECT review_id, app_name, score, TU_count, 'Login and account' AS theme FROM reviews WHERE "Login and account"
UNION ALL
SELECT review_id, app_name, score, TU_count, 'Ads and paywalls' AS theme FROM reviews WHERE "Ads and paywalls"
UNION ALL
SELECT review_id, app_name, score, TU_count, 'Support, money and scams' AS theme FROM reviews WHERE "Support, money and scams"
UNION ALL
SELECT review_id, app_name, score, TU_count, 'Missing or removed features' AS theme FROM reviews WHERE "Missing or removed features"
UNION ALL
SELECT review_id, app_name, score, TU_count, 'Privacy, spam and safety' AS theme FROM reviews WHERE "Privacy, spam and safety"
UNION ALL
SELECT review_id, app_name, score, TU_count, 'Design and usability' AS theme FROM reviews WHERE "Design and usability"
UNION ALL
SELECT review_id, app_name, score, TU_count, 'Unwanted or forced features' AS theme FROM reviews WHERE "Unwanted or forced features";
