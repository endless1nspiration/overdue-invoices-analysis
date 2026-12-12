# Tracking Late Customer Payments with SQL

An accounts receivable analysis that finds which customers are paying late, how much is overdue, and how long it has been outstanding. I cleaned the invoice and payment data in SQL (duplicates, missing due dates, orphan payments, overpayments) and calculated each invoice's outstanding balance. Then I grouped the unpaid invoices into aging buckets (Current, 1–30, 31–60, 61–90, 90+ days) and totaled them by customer. All 60 customers still owe money, and C021 owes the most at $42,974 across 17 invoices. A Power BI dashboard and a Power Automate reminder flow will follow. All data is synthetic sample data.

## How it's set up

The data lives in an Azure SQL Database on Microsoft Azure. I write and run all queries in VS Code with the SQL Server (mssql) extension.
