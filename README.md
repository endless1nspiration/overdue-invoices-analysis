# Tracking Late Customer Payments with SQL

An accounts receivable analysis that finds which customers are paying late, how much is overdue, and how long it has been outstanding. So far I've cleaned the invoice and payment data in SQL (duplicates, missing due dates, orphan payments, overpayments) and calculated each invoice's outstanding balance. Next I'll group unpaid balances into aging buckets (1–30, 31–60, 61–90, 90+ days) and total them by customer. A Power BI dashboard and a Power Automate reminder flow will follow. All data is synthetic sample data.

## How it's set up

The data lives in an Azure SQL Database (Basic tier) on Microsoft Azure, paid for with my Azure for Students credit. I write and run all queries in VS Code with the SQL Server (mssql) extension. The sample data and the script that loads it were generated with Claude (AI), with a few data problems planted on purpose so I could practice finding and fixing them.
