# What Do Reviewers Complain About in Popular Apps?

An end-to-end data analytics project analyzing 15,000 app-store reviews across 15 popular mobile applications to identify the most common complaints, understand their impact on ratings, and uncover app-specific issues and potential release-related hotspots.

![Dashboard overview](images/dashboard_1_overview.png)

## Business Question

Which customer complaint themes are most common, and which have the greatest impact on app ratings? The goal is to help product teams identify which issues to prioritize and where further investigation is needed.

## Data

- **Source:** User Feedback Dataset from the Top 15 Downloaded Mobile Applications (Zenodo, CC BY 4.0, doi:10.5281/zenodo.10204232).
- 15,000 reviews across 15 mobile applications (1,000 per app).
- Includes ratings, thumbs-up counts, app names, review text and app versions.
- After cleaning: **14,968 reviews**.

## Method

1. **Data Audit & Cleaning (Python/Pandas):** Checked missing values, duplicate text and data consistency. Removed 32 duplicate-text reviews and labelled 26 missing app versions as "Unknown".

2. **Theme Tagging:** Used keyword matching to classify reviews into 10 complaint themes. Validated the tagging approach, achieving 88.4% coverage of negative reviews.

3. **Theme Impact Analysis:** Measured complaint frequency, share of negative reviews, average rating differences and total star points lost.

4. **SQL Analysis (DuckDB):** Used SQL queries to analyze theme impact, compare complaints across apps and identify the top complaint themes. Cross-checked results against Python calculations.

5. **Release Hotspot Analysis:** Compared each app's busiest version with its other versions to identify changes in bug and update mentions alongside rating differences.

6. **Dashboard Development (Power BI):** Built a three-page interactive dashboard to communicate the findings.

## Key Findings

1. **Most Common Complaint:** Bugs and crashes were the leading complaint theme, appearing in 40.7% of negative reviews and accounting for the highest overall rating damage.

2. **Most Damaging Complaint:** Unwanted or forced features had the largest average rating drop (0.83 stars), despite having a relatively low complaint volume.

3. **App-Specific Complaints:** Top complaints differ across applications. For example, Cash App shows high support-related complaints (51.8%), Snapchat has missing or removed features (41.6%), and YouTube has ads and paywalls (44.7%).

4. **WhatsApp Release Hotspot:** Update-related mentions were higher in WhatsApp's busiest version (64.1%) compared with other versions (37.0%). This is a potential investigation lead, not proof that the update caused lower ratings.

## Dashboard

### Page 1: Overall Complaint Analysis

![Dashboard overview](images/dashboard_1_overview.png)

### Page 2: What to Fix First

![What to fix first](images/dashboard_2_what_to_fix_first.png)

### Page 3: App Deep-Dive

![App deep-dive](images/dashboard_3_app_deep_dive.png)

The Power BI file is available at `dashboard/user_feedback_dashboard.pbix`.

## Limitations

- The dataset contains no review dates, so app versions are used as a rough proxy for time.
- The sample is not random and is skewed towards low-rated and highly upvoted reviews. Findings describe patterns within this dataset, not the entire app market.
- Keyword matching identifies what reviewers mention, not what causes lower ratings.
- The "Ads and paywalls" theme also includes paid-tier limitations, not just advertisements.
- Version-level patterns indicate potential hotspots but do not establish causation.

## Repository Structure

```text
user-feedback-analysis/
├── data/
│   ├── raw/          original dataset
│   └── processed/    cleaned and themed data, summary tables
├── notebooks/        analysis notebooks 01 to 08
├── sql/              SQL analysis queries
├── dashboard/        Power BI dashboard file
├── images/           dashboard screenshots and charts
└── README.md         project documentation
```

## Tools & Technologies

- **Python:** Pandas, data cleaning and analysis
- **SQL:** DuckDB, analytical queries
- **Power BI:** Data visualization and dashboard development
- **Git & GitHub:** Version control and project documentation

## Project Outcome

This project demonstrates an end-to-end data analytics workflow, from raw data cleaning and exploratory analysis to SQL-based insights and interactive dashboard development. It highlights how data can help product teams understand customer feedback, prioritize complaints and identify areas for further investigation.

## How to Reproduce

1. Clone this repository.
2. Install the Python libraries: `pip install pandas duckdb matplotlib jupyter`
3. Run the notebooks in `notebooks/` in numerical order, 01 to 08. Each one reads the output of the previous one.
4. Open `dashboard/user_feedback_dashboard.pbix` in Power BI Desktop.