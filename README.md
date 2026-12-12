# Tracking Late Customer Payments with SQL

An accounts receivable analysis that finds which customers are paying late, how much is overdue, and how long it has been outstanding. I cleaned the invoice and payment data in SQL (duplicates, missing due dates, orphan payments, overpayments) and calculated each invoice's outstanding balance. Then I grouped the unpaid invoices into aging buckets (Current, 1–30, 31–60, 61–90, 90+ days) and totaled them by customer. I built a two page Power BI dashboard so a manager can see where the money is stuck and who to call first. A Power Automate reminder flow is next. The data is a practice dataset, not real company data.

![Dashboard front page](dashboard/dashboard%20front%20page.png)

## What I found

- Customers owe about $804K across 398 unpaid invoices, and all 60 customers have at least one.
- About $136K of that is more than 90 days late.
- C021 owes the most at $42,974 across 17 invoices.
- C001 owes $21,617 but is only 9 days late, so owing a lot doesn't always mean paying late.
- The data checks found 6 duplicate invoices, 8 invoices with no due date, 4 payments tied to invoice IDs that don't exist and 3 invoices that were overpaid.

## Who to call first

Page 2 plots every customer by how much they owe and how late their oldest invoice is. The ones in the top right are the first calls to make.

![Dashboard second page](dashboard/dashboard%20second%20page.png)

## Files

- `01_data_checks.sql` checks the data for problems before any math
- `02_outstanding_balance.sql` builds the balances, days late, aging buckets and customer totals one step at a time
- `dashboard/` has screenshots and a PDF export of the Power BI report

## How it's set up

The data lives in an Azure SQL Database on Microsoft Azure. I write and run all queries in VS Code with the SQL Server (mssql) extension. I saved the query results to Excel in OneDrive and built the dashboard in the Power BI web app.
