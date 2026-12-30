# Sales Forecasting and Demand Prediction Analysis

Final Project | Mentor: Tarun Kumar | Submitted by: samruddhi patil

## About the project
A retail company faces sudden changes in demand, weak sales planning and stock problems. In this project I studied four years of its sales, found the trends and busy seasons, and made a simple forecast for 2015.

## Dataset
Global Superstore, a public dataset from Kaggle. It describes a fictional global retail company.

- 51,290 order lines and 25,035 orders
- January 2011 to December 2014
- Categories: Technology, Furniture, Office Supplies

## Tools
Excel (cleaning), SQL Server (cleaning and analysis), Power BI (dashboard)

## What I did
1. Removed the Postal Code column, which was mostly blank.
2. Added Year and Month columns from the order date.
3. Checked for blank values and duplicate rows.
4. Imported the data into SQL Server and removed extra and non-breaking spaces from product names.
5. Studied daily, weekly, monthly and yearly sales, and product performance.
6. Tested the forecast on 2014 and then forecast 2015.

## Files
| File | Contents |
|---|---|
| Global_Superstore.xls | raw data |
| clean_Global_Superstore.xlsx | Data cleaned in Excel |
| analysis.sql | Analysis and forecast queries |
| Global_Superstore.pbix | Dashboard |
| Insights_and_Recommendations.docx | Findings and suggestions |

## Folder structure

```
Sales Forecasting & Demand Prediction/
├── raw_data/
│   └── Global Superstore.xlsx
├── cleaned_data/
│   ├── clean_Global Superstore.xlsx
│   └── clean_Global Superstore.csv
│   └──Global Superstore.xlsx
├── sql/
│   ├── check.sql
│   ├── create_database.sql
│   └── analysis.sql
├── dashboard/
│   ├── Global Superstore.pbix
│   ├── Global Superstore.pdf
├── documentation/
│   ├──Insights_and_Recommendations.md
└   ├──README.md


## Main results
- Total sales: 12.64 million. Profit: 1.47 million.
- Sales grew every year, from 2.26 million in 2011 to 4.30 million in 2014.
- November and December are the busiest months.
- Forecast for 2015: about 5.43 million.


![alt text](Screenshot_30-12-2026_152330_.jpeg)