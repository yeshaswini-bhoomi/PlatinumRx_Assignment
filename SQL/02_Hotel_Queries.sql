-- 1.For every user in the system, get the user_id and last booked room_no
SELECT b.user_id, b.room_no
FROM bookings b
JOIN (
    SELECT user_id, MAX(booking_date) AS last_booking
    FROM bookings
    GROUP BY user_id
) latest
ON b.user_id = latest.user_id 
AND b.booking_date = latest.last_booking;

-- 2.Get booking_id and total billing amount of every booking created in November, 2021
SELECT 
    bc.booking_id,
    SUM(bc.item_quantity * i.item_rate) AS total_amount
FROM booking_commercials bc
JOIN bookings b ON bc.booking_id = b.booking_id
JOIN items i ON bc.item_id = i.item_id
WHERE MONTH(b.booking_date) = 11
  AND YEAR(b.booking_date) = 2021
GROUP BY bc.booking_id;

-- 3. Get bill_id and bill amount of all the bills raised in October, 2021 having bill amount >1000

SELECT 
    bc.bill_id,
    SUM(bc.item_quantity * i.item_rate) AS bill_amount
FROM booking_commercials bc
JOIN items i ON bc.item_id = i.item_id
WHERE MONTH(bc.bill_date) = 10
  AND YEAR(bc.bill_date) = 2021
GROUP BY bc.bill_id
HAVING SUM(bc.item_quantity * i.item_rate) > 1000;

-- 4. Determine the most ordered and least ordered item of each month of year 2021

WITH item_totals AS (
    SELECT 
        MONTH(bc.bill_date) AS month,
        i.item_name,
        SUM(bc.item_quantity) AS total_qty
    FROM booking_commercials bc
    JOIN items i ON bc.item_id = i.item_id
    WHERE YEAR(bc.bill_date) = 2021
    GROUP BY MONTH(bc.bill_date), i.item_name
),
min_max AS (
    SELECT 
        month,
        MAX(total_qty) AS max_qty,
        MIN(total_qty) AS min_qty
    FROM item_totals
    GROUP BY month
)
SELECT 
    it.month,
    it.item_name,
    it.total_qty,
    CASE 
        WHEN it.total_qty = mm.max_qty THEN 'Most Ordered'
        WHEN it.total_qty = mm.min_qty THEN 'Least Ordered'
    END AS category
FROM item_totals it
JOIN min_max mm 
ON it.month = mm.month
WHERE it.total_qty = mm.max_qty 
   OR it.total_qty = mm.min_qty
ORDER BY it.month;

-- 5.Find the customers with the second highest bill value of each month of year 2021

WITH bill_totals AS (
    SELECT 
        u.user_id,
        MONTH(bc.bill_date) AS month,
        SUM(bc.item_quantity * i.item_rate) AS total_bill
    FROM booking_commercials bc
    JOIN bookings b ON bc.booking_id = b.booking_id
    JOIN users u ON b.user_id = u.user_id
    JOIN items i ON bc.item_id = i.item_id
    WHERE YEAR(bc.bill_date) = 2021
    GROUP BY u.user_id, MONTH(bc.bill_date)
)

SELECT bt1.user_id, bt1.month, bt1.total_bill
FROM bill_totals bt1
WHERE 1 = (
    SELECT COUNT(DISTINCT bt2.total_bill)
    FROM bill_totals bt2
    WHERE bt2.month = bt1.month
      AND bt2.total_bill > bt1.total_bill
);