# Power BI Dashboard Guide

## Suggested report layout

### Page 1 — Executive Overview
KPI cards:
- Total Revenue
- Total Profit
- Total Orders
- Units Sold
- Profit Margin %

Visuals:
- Line chart: Revenue by Order_Date (Month)
- Bar chart: Revenue by Region
- Donut chart: Revenue by Category
- Slicers: Region, Category, Customer_Segment, Order_Date

### Page 2 — Product & Discount Analysis
Visuals:
- Bar chart: Revenue by Product_Name (Top 10)
- Column chart: Profit by Category
- Matrix: Category > Product_Name with Sales, Profit, Quantity
- Column chart: Average Profit by Discount band

## Example DAX measures
```DAX
Total Revenue = SUM(retail_sales[Sales])

Total Profit = SUM(retail_sales[Profit])

Total Orders = DISTINCTCOUNT(retail_sales[Order_ID])

Units Sold = SUM(retail_sales[Quantity])

Profit Margin % = DIVIDE([Total Profit], [Total Revenue], 0)
```

## Formatting
- Format Revenue and Profit as Indian Rupee (₹).
- Format Profit Margin % as percentage.
- Sort month labels chronologically (use a month number or date hierarchy).
- Add descriptive titles and ensure slicers affect all relevant visuals.
- Check totals against SQL before publishing.
