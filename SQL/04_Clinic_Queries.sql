-- 1.Find the revenue we got from each sales channel in a given year
SELECT 
    sales_channel,
    SUM(amount) AS revenue
FROM clinic_sales
WHERE YEAR(datetime) = 2021
GROUP BY sales_channel;

-- 2.Find top 10 the most valuable customers for a given year

SELECT 
    uid,
    SUM(amount) AS total_spent
FROM clinic_sales
WHERE YEAR(datetime) = 2021
GROUP BY uid
ORDER BY total_spent DESC
LIMIT 10;

-- 3.Find month wise revenue, expense, profit , status (profitable / not-profitable) for a given year
WITH revenue AS (
    SELECT 
        MONTH(datetime) AS month,
        SUM(amount) AS total_revenue
    FROM clinic_sales
    WHERE YEAR(datetime) = 2021
    GROUP BY MONTH(datetime)
),
expenses_cte AS (
    SELECT 
        MONTH(datetime) AS month,
        SUM(amount) AS total_expense
    FROM expenses
    WHERE YEAR(datetime) = 2021
    GROUP BY MONTH(datetime)
)
SELECT 
    r.month,
    r.total_revenue,
    e.total_expense,
    (r.total_revenue - e.total_expense) AS profit,
    CASE 
        WHEN (r.total_revenue - e.total_expense) > 0 THEN 'Profitable'
        ELSE 'Not Profitable'
    END AS status
FROM revenue r
JOIN expenses_cte e ON r.month = e.month;

-- 4.For each city find the most profitable clinic for a given month
SELECT cp1.city, cp1.month, cp1.clinic_name, cp1.profit
FROM (
    SELECT 
        c.cid,
        c.clinic_name,
        c.city,
        MONTH(cs.datetime) AS month,
        SUM(cs.amount) - SUM(IFNULL(e.amount,0)) AS profit
    FROM clinics c
    LEFT JOIN clinic_sales cs ON c.cid = cs.cid
    LEFT JOIN expenses e ON c.cid = e.cid
    WHERE YEAR(cs.datetime) = 2021
    GROUP BY c.cid, c.clinic_name, c.city, MONTH(cs.datetime)
) cp1
WHERE cp1.profit = (
    SELECT MAX(sub.profit)
    FROM (
        SELECT 
            c2.cid,
            SUM(cs2.amount) - SUM(IFNULL(e2.amount,0)) AS profit
        FROM clinics c2
        LEFT JOIN clinic_sales cs2 ON c2.cid = cs2.cid
        LEFT JOIN expenses e2 ON c2.cid = e2.cid
        WHERE YEAR(cs2.datetime) = 2021
          AND c2.city = cp1.city
          AND MONTH(cs2.datetime) = cp1.month
        GROUP BY c2.cid
    ) sub
);

-- 5.For each state find the second least profitable clinic for a given month
SELECT cp1.state, cp1.month, cp1.clinic_name, cp1.profit
FROM (
    SELECT 
        c.cid,
        c.clinic_name,
        c.state,
        MONTH(cs.datetime) AS month,
        SUM(cs.amount) - SUM(IFNULL(e.amount,0)) AS profit
    FROM clinics c
    LEFT JOIN clinic_sales cs ON c.cid = cs.cid
    LEFT JOIN expenses e ON c.cid = e.cid
    WHERE YEAR(cs.datetime) = 2021
    GROUP BY c.cid, c.clinic_name, c.state, MONTH(cs.datetime)
) cp1
WHERE 1 = (
    SELECT COUNT(*)
    FROM (
        SELECT 
            c2.cid,
            SUM(cs2.amount) - SUM(IFNULL(e2.amount,0)) AS profit
        FROM clinics c2
        LEFT JOIN clinic_sales cs2 ON c2.cid = cs2.cid
        LEFT JOIN expenses e2 ON c2.cid = e2.cid
        WHERE YEAR(cs2.datetime) = 2021
          AND c2.state = cp1.state
          AND MONTH(cs2.datetime) = cp1.month
        GROUP BY c2.cid
    ) cp2
    WHERE cp2.profit < cp1.profit
);