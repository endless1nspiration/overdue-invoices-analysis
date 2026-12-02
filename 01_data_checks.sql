SELECT COUNT(*) AS customer_rows FROM dbo.customers;
SELECT COUNT(*) AS invoice_rows FROM dbo.invoices;
SELECT COUNT(*) AS payment_rows FROM dbo.payments;
-- 8 invoices have no due date, need to handle before aging
SELECT COUNT(*) AS missing_due_dates FROM dbo.invoices WHERE due_date IS NULL;