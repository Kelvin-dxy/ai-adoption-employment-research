/*
============================================================
PROJECT: AI WORKFORCE RESEARCH
============================================================

TITLE:
Artificial Intelligence Adoption, Employment and Workforce
Patterns Across Selected U.S. Industry Sectors

DATA SOURCE:
U.S. Census Bureau
Business Trends and Outlook Survey (BTOS)
Sector Dataset

REPORTING PERIOD:
202623

RESEARCH SCOPE:
Eight selected U.S. industry sectors.

PURPOSE:
To examine business AI adoption, employee generative AI use,
employment changes, and new-hire trends across the selected
industry sectors.

DATABASE:
ai_workforce_research

TABLES:
1. ai_adoption_by_sector
2. generative_ai_use_by_sector
3. employment_impact_by_sector
4. hiring_impact_by_sector
5. correlation_results

VIEWS:
1. sector_ai_employment_analysis
2. full_ai_workforce_analysis

DATA NOTES:
- S represents a suppressed estimate, not zero.
- Only eight selected sectors are included.
- Suppressed estimates are excluded where necessary.
- Correlation indicates association, not causation.
- Findings should not be generalised to all U.S. industries.

============================================================
*/


SELECT current_database();


-- TABLE 1: AI adoption by industry (Question 7)

CREATE TABLE ai_adoption_by_sector (
    sector_code TEXT,
    industry TEXT NOT NULL,
    question_id INTEGER,
    reporting_period INTEGER,
    yes_pct NUMERIC(5,2),
    no_pct NUMERIC(5,2),
    dont_know_pct NUMERIC(5,2),
    data_notes TEXT,
    PRIMARY KEY (sector_code, reporting_period)
);

INSERT INTO ai_adoption_by_sector VALUES
('11', 'Agriculture', 7, 202623, NULL, 87.2, NULL, 'Yes and Do not know suppressed'),
('21', 'Mining', 7, 202623, 10.1, 77.2, 12.7, 'Complete'),
('22', 'Utilities', 7, 202623, NULL, 73.2, 16.6, 'Yes suppressed'),
('31', 'Manufacturing', 7, 202623, 22.4, 67.9, 9.7, 'Complete'),
('44', 'Retail Trade', 7, 202623, 21.6, 65.9, 12.4, 'Complete'),
('51', 'Information', 7, 202623, 49.6, 36.9, 13.5, 'Complete'),
('54', 'Professional Services', 7, 202623, 40.8, 46.9, 12.2, 'Complete'),
('72', 'Accommodation and Food', 7, 202623, 14.3, 67.9, 17.8, 'Complete');


-- TABLE 2: Employment impact by industry (Question 9)

CREATE TABLE employment_impact_by_sector (
    sector_code TEXT,
    industry TEXT NOT NULL,
    question_id INTEGER,
    reporting_period INTEGER,
    increased_pct NUMERIC(5,2),
    decreased_pct NUMERIC(5,2),
    no_change_pct NUMERIC(5,2),
    dont_know_pct NUMERIC(5,2),
    data_notes TEXT,
    PRIMARY KEY (sector_code, reporting_period)
);


INSERT INTO employment_impact_by_sector VALUES
('11', 'Agriculture', 9, 202623, NULL, NULL, 100.0, NULL, 'All estimates except No change suppressed'),
('21', 'Mining', 9, 202623, NULL, NULL, 91.2, NULL, 'All estimates except No change suppressed'),
('22', 'Utilities', 9, 202623, NULL, NULL, 96.2, NULL, 'All estimates except No change suppressed'),
('31', 'Manufacturing', 9, 202623, 6.2, 1.9, 89.6, 2.3, 'Complete'),
('44', 'Retail Trade', 9, 202623, 6.9, 3.0, 88.9, NULL, 'Do not know suppressed'),
('51', 'Information', 9, 202623, 10.9, 6.1, 77.3, 5.7, 'Complete'),
('54', 'Professional Services', 9, 202623, 7.8, 3.1, 86.4, 2.7, 'Complete'),
('72', 'Accommodation and Food', 9, 202623, 6.5, NULL, 88.6, 3.0, 'Decreased suppressed');


SELECT COUNT(*) FROM employment_impact_by_sector;


SELECT
    a.sector_code,
    a.industry,
    a.yes_pct AS ai_adoption_pct,
    e.increased_pct AS employment_increased_pct,
    e.decreased_pct AS employment_decreased_pct,
    e.no_change_pct AS employment_no_change_pct
FROM ai_adoption_by_sector AS a
INNER JOIN employment_impact_by_sector AS e
    ON a.sector_code = e.sector_code
ORDER BY a.yes_pct DESC NULLS LAST;



SELECT
    a.industry,
    CASE
        WHEN a.yes_pct IS NULL THEN 'Suppressed / Missing'
        ELSE 'Available'
    END AS ai_adoption_status,
    CASE
        WHEN e.increased_pct IS NULL THEN 'Suppressed / Missing'
        ELSE 'Available'
    END AS employment_increase_status,
    CASE
        WHEN e.no_change_pct IS NULL THEN 'Suppressed / Missing'
        ELSE 'Available'
    END AS employment_no_change_status
FROM ai_adoption_by_sector AS a
JOIN employment_impact_by_sector AS e
    ON a.sector_code = e.sector_code
ORDER BY a.sector_code;


SELECT
    COUNT(*) AS total_industries,
    COUNT(a.yes_pct) AS ai_adoption_available,
    COUNT(e.increased_pct) AS employment_increase_available,
    COUNT(e.decreased_pct) AS employment_decrease_available,
    COUNT(e.no_change_pct) AS employment_no_change_available,
    COUNT(e.dont_know_pct) AS employment_dont_know_available
FROM ai_adoption_by_sector AS a
JOIN employment_impact_by_sector AS e
    ON a.sector_code = e.sector_code;


SELECT
    industry,
    yes_pct + no_pct + dont_know_pct AS ai_response_total
FROM ai_adoption_by_sector
WHERE yes_pct IS NOT NULL
  AND no_pct IS NOT NULL
  AND dont_know_pct IS NOT NULL
ORDER BY industry;


SELECT
    industry,
    increased_pct
        + decreased_pct
        + no_change_pct
        + dont_know_pct AS employment_response_total
FROM employment_impact_by_sector
WHERE increased_pct IS NOT NULL
  AND decreased_pct IS NOT NULL
  AND no_change_pct IS NOT NULL
  AND dont_know_pct IS NOT NULL
ORDER BY industry;


SELECT
    COUNT(*) AS industries_compared,
    ROUND(
        CORR(a.yes_pct, e.increased_pct)::numeric,
        3
    ) AS adoption_employment_correlation
FROM ai_adoption_by_sector AS a
JOIN employment_impact_by_sector AS e
    ON a.sector_code = e.sector_code
WHERE a.yes_pct IS NOT NULL
  AND e.increased_pct IS NOT NULL;

SELECT
    a.industry,
    a.yes_pct AS ai_adoption,
    e.increased_pct AS employment_increase
FROM ai_adoption_by_sector a
JOIN employment_impact_by_sector e
    ON a.sector_code = e.sector_code
WHERE a.yes_pct IS NOT NULL
  AND e.increased_pct IS NOT NULL
ORDER BY a.yes_pct DESC;





SELECT
    COUNT(*) AS industries_compared,
    ROUND(
        CORR(a.yes_pct, e.increased_pct)::numeric,
        3
    ) AS correlation_without_information
FROM ai_adoption_by_sector a
JOIN employment_impact_by_sector e
    ON a.sector_code = e.sector_code
WHERE a.yes_pct IS NOT NULL
  AND e.increased_pct IS NOT NULL
  AND a.industry <> 'Information';


SELECT
    a.industry,
    a.yes_pct AS ai_adoption_pct,
    e.decreased_pct AS employment_decreased_pct
FROM ai_adoption_by_sector a
JOIN employment_impact_by_sector e
    ON a.sector_code = e.sector_code
WHERE a.yes_pct IS NOT NULL
  AND e.decreased_pct IS NOT NULL
ORDER BY a.yes_pct DESC;
  
SELECT
    COUNT(*) AS industries_compared,
    ROUND(
        CORR(a.yes_pct, e.decreased_pct)::numeric,
        3
    ) AS adoption_employment_decrease_correlation
FROM ai_adoption_by_sector a
JOIN employment_impact_by_sector e
    ON a.sector_code = e.sector_code
WHERE a.yes_pct IS NOT NULL
  AND e.decreased_pct IS NOT NULL;

SELECT
    COUNT(*) AS industries_compared,
    ROUND(
        CORR(a.yes_pct, e.no_change_pct)::numeric,
        3
    ) AS adoption_employment_no_change_correlation
FROM ai_adoption_by_sector a
JOIN employment_impact_by_sector e
    ON a.sector_code = e.sector_code
WHERE a.yes_pct IS NOT NULL
  AND e.no_change_pct IS NOT NULL;


-- TABLE 5: CORRELATION RESULTS
CREATE TABLE correlation_results (
    employment_outcome TEXT PRIMARY KEY,
    industries_compared INTEGER,
    correlation_value NUMERIC(6,3),
    interpretation TEXT
);

INSERT INTO correlation_results VALUES
('Employment increased', 5, 0.892,
 'Positive association'),
('Employment decreased', 4, 0.836,
 'Positive association'),
('Employment no change', 6, -0.882,
 'Negative association');

SELECT *
FROM correlation_results;

SELECT *
FROM sector_ai_employment_analysis
ORDER BY ai_adoption_pct DESC NULLS LAST;


SELECT
    industry,
    ai_adoption_pct,
    employment_increased_pct,
    employment_decreased_pct,
    employment_no_change_pct,
    ROUND(
        employment_increased_pct - employment_decreased_pct,
        2
    ) AS reported_employment_balance
FROM sector_ai_employment_analysis
WHERE employment_increased_pct IS NOT NULL
  AND employment_decreased_pct IS NOT NULL
ORDER BY reported_employment_balance DESC;

-- TABLE 3: GENERATIVE AI USE BY INDUSTRY

CREATE TABLE generative_ai_use_by_sector (
    sector_code TEXT,
    industry TEXT,
    question_id INTEGER,
    reporting_period INTEGER,
    yes_percentage NUMERIC,
    no_percentage NUMERIC,
    dont_know_percentage NUMERIC,
    data_notes TEXT
);


INSERT INTO generative_ai_use_by_sector VALUES
('11', 'Agriculture', 8, 202623, NULL, 91.8, NULL, 'Yes and Do not know suppressed'),
('21', 'Mining', 8, 202623, 9.9, 80.2, 10.0, 'Complete'),
('22', 'Utilities', 8, 202623, 30.3, 55.8, NULL, 'Do not know suppressed'),
('31', 'Manufacturing', 8, 202623, 25.2, 65.0, 9.8, 'Complete'),
('44', 'Retail Trade', 8, 202623, 21.6, 65.5, 12.9, 'Complete'),
('51', 'Information', 8, 202623, 53.7, 34.2, 12.1, 'Complete'),
('54', 'Professional Services', 8, 202623, 43.5, 43.1, 13.3, 'Complete'),
('72', 'Accommodation and Food', 8, 202623, 14.2, 67.8, 18.0, 'Complete');


SELECT *
FROM generative_ai_use_by_sector;

-- TABLE 4: HIRING IMPACT BY INDUSTRY
CREATE TABLE hiring_impact_by_sector (
    sector_code TEXT,
    industry TEXT NOT NULL,
    question_id INTEGER,
    reporting_period INTEGER,
    increased_pct NUMERIC(5,2),
    decreased_pct NUMERIC(5,2),
    no_change_pct NUMERIC(5,2),
    dont_know_pct NUMERIC(5,2),
    data_notes TEXT,
    PRIMARY KEY (sector_code, reporting_period)
);

INSERT INTO hiring_impact_by_sector VALUES
('11', 'Agriculture', 10, 202623, NULL, NULL, 100.0, NULL, 'Increased, Decreased and Do not know suppressed'),
('21', 'Mining', 10, 202623, NULL, NULL, 100.0, NULL, 'Increased, Decreased and Do not know suppressed'),
('22', 'Utilities', 10, 202623, NULL, NULL, 96.2, NULL, 'Increased, Decreased and Do not know suppressed'),
('31', 'Manufacturing', 10, 202623, 1.5, 2.5, 91.0, 5.0, 'Complete'),
('44', 'Retail Trade', 10, 202623, 3.3, 3.3, 90.6, 2.8, 'Complete'),
('51', 'Information', 10, 202623, NULL, 8.4, 86.4, 3.8, 'Increased suppressed'),
('54', 'Professional Services', 10, 202623, 2.7, 4.0, 89.7, 3.5, 'Rounding difference'),
('72', 'Accommodation and Food', 10, 202623, 1.0, 2.5, 93.8, 2.7, 'Complete');

SELECT *
FROM hiring_impact_by_sector;



CREATE OR REPLACE VIEW full_ai_workforce_analysis AS
SELECT
    a.sector_code,
    a.industry,
    a.reporting_period,

    a.yes_pct AS business_ai_adoption_pct,

    g.yes_pct AS employee_generative_ai_pct,

    e.increased_pct AS total_employees_increased_pct,
    e.decreased_pct AS total_employees_decreased_pct,
    e.no_change_pct AS total_employees_no_change_pct,

    h.increased_pct AS new_hiring_increased_pct,
    h.decreased_pct AS new_hiring_decreased_pct,
    h.no_change_pct AS new_hiring_no_change_pct,

    a.data_notes AS adoption_notes,
    g.data_notes AS generative_ai_notes,
    e.data_notes AS employment_notes,
    h.data_notes AS hiring_notes

FROM ai_adoption_by_sector a

INNER JOIN generative_ai_use_by_sector g
    ON a.sector_code = g.sector_code
   AND a.reporting_period = g.reporting_period

INNER JOIN employment_impact_by_sector e
    ON a.sector_code = e.sector_code
   AND a.reporting_period = e.reporting_period

INNER JOIN hiring_impact_by_sector h
    ON a.sector_code = h.sector_code
   AND a.reporting_period = h.reporting_period;


SELECT *
FROM full_ai_workforce_analysis
ORDER BY business_ai_adoption_pct DESC NULLS LAST;

SELECT
    COUNT(*) AS total_industries,

    COUNT(business_ai_adoption_pct) AS business_ai_adoption_available,

    COUNT(employee_generative_ai_pct) AS generative_ai_use_available,

    COUNT(total_employees_increased_pct) AS total_employment_increase_available,

    COUNT(new_hiring_increased_pct) AS new_hiring_increase_available

FROM full_ai_workforce_analysis;

SELECT
    industry,
    business_ai_adoption_pct,
    employee_generative_ai_pct,
    ROUND(
        employee_generative_ai_pct - business_ai_adoption_pct,
        2
    ) AS usage_difference
FROM full_ai_workforce_analysis
WHERE business_ai_adoption_pct IS NOT NULL
  AND employee_generative_ai_pct IS NOT NULL
ORDER BY business_ai_adoption_pct DESC;


SELECT
    'Business AI adoption vs total employment increase' AS relationship,
    COUNT(*) AS industries_compared,
    ROUND(CORR(business_ai_adoption_pct,
                total_employees_increased_pct)::numeric, 3) AS correlation
FROM full_ai_workforce_analysis
WHERE business_ai_adoption_pct IS NOT NULL
  AND total_employees_increased_pct IS NOT NULL

UNION ALL

SELECT
    'Generative AI use vs total employment increase',
    COUNT(*),
    ROUND(CORR(employee_generative_ai_pct,
                total_employees_increased_pct)::numeric, 3)
FROM full_ai_workforce_analysis
WHERE employee_generative_ai_pct IS NOT NULL
  AND total_employees_increased_pct IS NOT NULL

UNION ALL

SELECT
    'Business AI adoption vs new hiring increase',
    COUNT(*),
    ROUND(CORR(business_ai_adoption_pct,
                new_hiring_increased_pct)::numeric, 3)
FROM full_ai_workforce_analysis
WHERE business_ai_adoption_pct IS NOT NULL
  AND new_hiring_increased_pct IS NOT NULL

UNION ALL

SELECT
    'Generative AI use vs new hiring increase',
    COUNT(*),
    ROUND(CORR(employee_generative_ai_pct,
                new_hiring_increased_pct)::numeric, 3)
FROM full_ai_workforce_analysis
WHERE employee_generative_ai_pct IS NOT NULL
  AND new_hiring_increased_pct IS NOT NULL;

SELECT
    industry,
    employee_generative_ai_pct,
    new_hiring_increased_pct,
    new_hiring_decreased_pct,
    new_hiring_no_change_pct
FROM full_ai_workforce_analysis
ORDER BY employee_generative_ai_pct DESC NULLS LAST;


SELECT
    industry,
    employee_generative_ai_pct,
    new_hiring_increased_pct
FROM full_ai_workforce_analysis
WHERE employee_generative_ai_pct IS NOT NULL
  AND new_hiring_increased_pct IS NOT NULL
ORDER BY employee_generative_ai_pct DESC;


SELECT
    industry,
    increased_pct,
    decreased_pct,
    ROUND(increased_pct - decreased_pct, 2)
        AS hiring_difference
FROM hiring_impact_by_sector
WHERE increased_pct IS NOT NULL
  AND decreased_pct IS NOT NULL
ORDER BY hiring_difference DESC;


