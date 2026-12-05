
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

-- removed the duplicate invoices, adds up payments per invoice, then subtracts what was paid from what was billed
