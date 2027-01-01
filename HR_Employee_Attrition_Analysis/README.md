# HR Employee Attrition Analysis

End-to-end data analytics portfolio project by Chirag Patel using Python, MySQL and Power BI. The dataset is synthetic.

## Dashboard

![Power BI dashboard](07_Dashboard_Preview.png)

## Objectives

Analyze workforce composition, salary patterns and employee attrition by department, overtime and satisfaction.

## Workflow

1. Clean the 1,010 raw records using Python and Pandas; remove 10 duplicates and handle missing values.
2. Analyze the 1,000 cleaned records with MySQL and exploratory visualizations.
3. Build five DAX KPIs, six charts and three interactive slicers in Power BI.
4. Summarize findings and retention recommendations in the [business report](08_Business_Report.pdf).

## Key results

| Metric | Value |
|---|---:|
| Employees | 1,000 |
| Employees left | 202 |
| Active employees | 798 |
| Attrition rate | 20.20% |
| Average monthly salary | 54.70K |
| Overtime attrition | 33.23% |
| Non-overtime attrition | 14.01% |
| Sales attrition | 25.76% |

Overtime employees have approximately 2.37 times the attrition rate of non-overtime employees. These are descriptive associations, not causal findings.

## Reproduce locally

- Install Python with pandas, numpy, matplotlib and seaborn; open the cleaning and EDA notebooks.
- Import the cleaned CSV into MySQL database `hr_cl`, table `employees`, and run the SQL analysis file.
- Open the Power BI report in Power BI Desktop, update the MySQL connection to your own server and credentials, and refresh. Install the MySQL connector if required.
- Never commit database passwords or private credentials.

## Limitations

Synthetic data; results are illustrative. The attrition rate is a dataset proportion, not an annualized turnover rate.
