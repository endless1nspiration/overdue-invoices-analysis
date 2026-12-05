SELECT COUNT(*) AS customer_rows FROM dbo.customers;
SELECT COUNT(*) AS invoice_rows FROM dbo.invoices;
SELECT COUNT(*) AS payment_rows FROM dbo.payments;
-- 8 invoices have no due date, need to handle before aging
SELECT COUNT(*) AS missing_due_dates FROM dbo.invoices WHERE due_date IS NULL;

-- checking for duplicate invoice IDs
SELECT invoice_id, COUNT(*) AS times_listed
FROM dbo.invoices
GROUP BY invoice_id
HAVING COUNT(*) > 1;
-- result: 6 invoice IDs appear twice.

-- looking at the duplicate rows side by side
SELECT *
FROM dbo.invoices
WHERE invoice_id IN ('INV00345', 'INV00690', 'INV01035', 'INV01380', 'INV01725', 'INV02070')
ORDER BY invoice_id;

-- checking for payments with no matching invoice
SELECT p.*
FROM dbo.payments p
LEFT JOIN dbo.invoices i ON p.invoice_id = i.invoice_id
WHERE i.invoice_id IS NULL;

-- checking for invoices paid more than their amount
SELECT i.invoice_id, i.amount, SUM(p.amount_paid) AS total_paid
FROM dbo.invoices i
JOIN dbo.payments p ON i.invoice_id = p.invoice_id
GROUP BY i.invoice_id, i.amount
HAVING SUM(p.amount_paid) > i.amount;

-- also checking for paid invoices with no payments
SELECT i.invoice_id, i.amount, i.status
FROM dbo.invoices i
LEFT JOIN dbo.payments p ON i.invoice_id = p.invoice_id
WHERE i.status = 'Paid' AND p.payment_id IS NULL;

-- checking for messy region names
SELECT region, COUNT(*) AS customer_count
FROM dbo.customers
GROUP BY region
ORDER BY region;

-- checking for regions with wrong capitalization or extra spaces
SELECT customer_id, region
FROM dbo.customers
WHERE region COLLATE Latin1_General_CS_AS NOT IN ('North', 'South', 'East', 'West')
   OR DATALENGTH(region) <> DATALENGTH(LTRIM(RTRIM(region)));

-- result: C007 and C033 have lowercase regions, GROUP BY hid them because SQL Server ignores case by default  