
-- outstanding balance for each invoice

WITH clean_invoices AS (
    SELECT DISTINCT *
    FROM dbo.invoices
),
payment_totals AS (
    SELECT invoice_id, SUM(amount_paid) AS total_paid
    FROM dbo.payments
    GROUP BY invoice_id
)
SELECT i.invoice_id, i.customer_id, i.due_date, i.amount,
       COALESCE(p.total_paid, 0) AS total_paid,
       i.amount - COALESCE(p.total_paid, 0) AS balance
FROM clean_invoices i
LEFT JOIN payment_totals p ON i.invoice_id = p.invoice_id
ORDER BY balance DESC;

-- Removed the duplicate invoices, adds up payments per invoice, then subtracts what was paid from what was billed

WITH clean_invoices AS (
    SELECT DISTINCT *
    FROM dbo.invoices
),
payment_totals AS (
    SELECT invoice_id, SUM(amount_paid) AS total_paid
    FROM dbo.payments
    GROUP BY invoice_id
)
SELECT i.invoice_id, i.customer_id, i.due_date, i.amount,
       COALESCE(p.total_paid, 0) AS total_paid,
      i.amount - COALESCE(p.total_paid, 0) AS balance,
      DATEDIFF(DAY, i.due_date, '2026-11-30') AS days_late
FROM clean_invoices i
LEFT JOIN payment_totals p ON i.invoice_id = p.invoice_id
WHERE i.amount - COALESCE(p.total_paid, 0) > 0
ORDER BY balance DESC;

-- Counted how many days past due each invoice is as of Nov 30, kept only invoices with money still owed. 398 are unpaid, some aren't due yet, and the oldest has been late for 326 days

WITH clean_invoices AS (
    SELECT DISTINCT *
    FROM dbo.invoices
),
payment_totals AS (
    SELECT invoice_id, SUM(amount_paid) AS total_paid
    FROM dbo.payments
    GROUP BY invoice_id
)
SELECT i.invoice_id, i.customer_id, i.due_date, i.amount,
       COALESCE(p.total_paid, 0) AS total_paid,
      i.amount - COALESCE(p.total_paid, 0) AS balance,
      DATEDIFF(DAY, i.due_date, '2026-11-30') AS days_late,
      CASE
    WHEN i.due_date IS NULL THEN 'No due date'
    WHEN DATEDIFF(DAY, i.due_date, '2026-11-30') <= 0 THEN 'Current'
    WHEN DATEDIFF(DAY, i.due_date, '2026-11-30') <= 30 THEN '1-30'
    WHEN DATEDIFF(DAY, i.due_date, '2026-11-30') <= 60 THEN '31-60'
    WHEN DATEDIFF(DAY, i.due_date, '2026-11-30') <= 90 THEN '61-90'
    ELSE '90+'
END AS aging_bucket
FROM clean_invoices i
LEFT JOIN payment_totals p ON i.invoice_id = p.invoice_id
WHERE i.amount - COALESCE(p.total_paid, 0) > 0
ORDER BY balance DESC;

-- Grouped each unpaid invoice into an aging bucket (Current, 1-30, 31-60, 61-90, 90+) based on how late it is
-- Invoices without a due date get their own group