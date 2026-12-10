# Retail Sales & Profitability Analysis

## Project objective
Analyze a sample retail company's 2025 order data to understand revenue, profit, product/category performance, regional performance, and discount patterns.

## Tools
- Excel: inspect data, check data types, create PivotTables, and build quick summaries.
- MySQL: answer business questions with aggregation, grouping, sorting, and CASE expressions.
- Power BI: build an interactive dashboard from the cleaned CSV or imported SQL table.

## Files
- `retail_sales_data.csv` — 500 synthetic order records.
- `analysis_queries.sql` — eight ready-to-run SQL analyses.
- `power_bi_dashboard_guide.md` — dashboard layout, measures, and visuals.
- `project_explanation.md` — concise project walkthrough and interview talking points.

## Dataset fields
Order_ID, Order_Date, Region, City, Customer_Segment, Product_Name, Category, Sub_Category, Quantity, Unit_Price, Discount, Sales, Estimated_Cost, Profit, Payment_Method.

**Important:** This is synthetic practice data, not real company data. `Estimated_Cost` and `Profit` are simulated for learning purposes.

## How to complete the project
1. Open the CSV in Excel. Check missing values, duplicates, date/number formats, and unusual values.
2. Create a MySQL database, import the CSV into a table named `retail_sales`, and run `analysis_queries.sql`.
3. Import the CSV or SQL table into Power BI.
4. Build the report using the guide in `power_bi_dashboard_guide.md`.
5. Write 3–5 observations based on your own dashboard and SQL results. Do not copy sample observations without checking them.

## Dataset validation snapshot
- Rows: 500
- Orders: 500
- Revenue in sample data: ₹2,444,904.80
- Profit in sample data: ₹320,616.18
- Highest-revenue region in this generated dataset: North
- Highest-revenue category in this generated dataset: Furniture
- Highest-revenue product in this generated dataset: Office Chair
- Highest-revenue month number: 2

These are results from this practice dataset only; they are not industry benchmarks.
