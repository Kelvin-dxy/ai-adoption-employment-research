# AI Adoption and Employment Research

An analysis of artificial intelligence adoption, employment patterns and workforce changes across selected U.S. industries using U.S. Census Bureau Business Trends and Outlook Survey (BTOS) data.

## 1. Project Overview

This project examines artificial intelligence adoption across selected U.S. industries and explores how reported AI adoption relates to employment changes and workforce hiring patterns.

The research uses secondary data from the U.S. Census Bureau's Business Trends and Outlook Survey (BTOS). It combines data preparation, data quality checks, descriptive analysis and SQL-based querying to investigate differences across industries.

## 2. Research Objectives

The main objectives of this research are to:

- Examine reported business AI adoption across selected industries.
- Analyse employee generative AI use across the selected industries.
- Examine reported employment increases, decreases and unchanged employment levels.
- Investigate how businesses report AI affecting new-hire numbers.
- Explore relationships between AI adoption and employment indicators using correlation analysis.

## 3. Data Source and Scope

**Source:** U.S. Census Bureau Business Trends and Outlook Survey (BTOS).

**Dataset:** Sector dataset.

**Reporting period:** 202623.

The research focuses on eight selected U.S. industry sectors:

1. Agriculture, Forestry, Fishing and Hunting
2. Mining, Quarrying, and Oil and Gas Extraction
3. Utilities
4. Manufacturing
5. Retail Trade
6. Information
7. Professional, Scientific, and Technical Services
8. Accommodation and Food Services

Other industries available in the broader BTOS dataset were not included in this analysis.

## 4. Tools and Technologies

- **LibreOffice Calc:** Data preparation, cleaning, validation, calculations, industry comparisons and visualisations.
- **PostgreSQL:** Relational database management and storage of structured research data.
- **pgAdmin 4:** Database administration and SQL query execution.
- **SQL:** Data retrieval, aggregation, joins, analysis and correlation calculations.
- **GitHub:** Project documentation, version control and portfolio presentation.

## 5. Research Methodology

The study adopted a quantitative, descriptive research design using secondary survey data.

The analysis examined four main areas:

- Business AI adoption (Q7).
- Employee generative AI use (Q8).
- Changes in total employment (Q9).
- The reported impact of AI on new employees hired (Q10).

The dataset was prepared and examined in LibreOffice Calc before structured data was stored and analysed in PostgreSQL.

SQL queries were used to retrieve, aggregate and compare industry-level results. Correlation analysis was also conducted to explore relationships between selected AI adoption indicators and employment outcomes.

Correlation results are interpreted as exploratory relationships and not evidence of causation.

## 6. Key Findings

The analysis produced several notable observations:

- The Information industry recorded the highest reported business AI adoption among the selected industries, at 49.6%.
- Professional, Scientific, and Technical Services followed with 40.8% business AI adoption.
- Information also recorded the highest reported employment increase among the selected industries, at 10.9%.
- Manufacturing recorded 22.4% business AI adoption but a 6.2% employment increase.
- Retail Trade recorded 21.6% business AI adoption and a 6.9% employment increase.
- The relationship between AI adoption and employment outcomes varied across industries.

### Correlation Analysis

| Relationship examined | Industries compared (n) | Correlation (r) |
|---|---:|---:|
| Business AI adoption vs. total employment increase | 5 | +0.892 |
| Employee generative AI use vs. total employment increase | 5 | +0.883 |
| Business AI adoption vs. new-hiring increase | 4 | +0.523 |
| Employee generative AI use vs. new-hiring increase | 4 | +0.472 |

These results indicate positive associations within the available industry comparisons. However, the small comparison samples mean the results should be interpreted cautiously.

## 7. Important Limitations

- The analysis covers only eight selected U.S. industry sectors, not every industry represented in the BTOS.
- The research uses one reporting period.
- Some estimates were suppressed in the original dataset because they did not meet publication standards.
- Correlation does not establish causation.
- The small number of industry observations limits the strength and generalisability of the correlation findings.

Suppressed estimates were treated as unavailable rather than as zero.

## 8. Project Files

The repository is organised into the following folders:

### `data/`
Contains the research workbook used for data preparation, calculations, comparisons and visualisations.

### `sql/`
Contains the SQL analysis script used for database creation, data insertion and analytical queries.

### `docs/`
Contains the completed research report in PDF and Word formats.

## 9. Conclusion

This research demonstrates the use of spreadsheet analysis, relational database management and SQL to investigate AI adoption and employment patterns across selected U.S. industries.

The findings show that industries differ in their reported levels of AI adoption and employment changes. The observed relationships provide useful exploratory insights but should not be interpreted as proof that AI adoption directly causes employment increases or decreases.

The project also demonstrates practical skills in data preparation, data quality management, SQL querying, descriptive analysis, correlation analysis and research documentation.
