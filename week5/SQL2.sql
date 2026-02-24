-- #1
SELECT d.orderNumber, o.status, SUM(d.quantityOrdered * d.priceEach) AS "Total Price"
FROM classicmodels.orderdetails d,
     classicmodels.orders o
WHERE d.ordernumber = o.ordernumber
  AND o.status = 'Shipped'
GROUP BY d.orderNumber, o.status
LIMIT 10;

-- #2
SELECT o.ordernumber,
       o.orderdate,
       c.customername,
       d.orderlinenumber,
       p.productname,
       d.quantityordered,
       d.priceeach
FROM classicmodels.orders o,
     classicmodels.orderdetails d,
     classicmodels.customers c,
     classicmodels.products p
WHERE d.ordernumber = o.ordernumber
  AND o.customernumber = c.customernumber
  AND d.productcode = p.productcode
ORDER BY o.ordernumber, d.orderlinenumber
LIMIT 10;

-- #3
SELECT o.orderNumber,
       SUM(d.quantityOrdered)               AS itemsCount,
       SUM(d.quantityOrdered * d.priceEach) AS totalPrice
FROM classicmodels.orders o
         INNER JOIN classicmodels.orderdetails d
                    ON d.orderNumber = o.orderNumber
GROUP BY o.orderNumber
HAVING SUM(d.quantityOrdered * d.priceEach) > 10000
ORDER BY totalPrice
LIMIT 10;

-- #4
SELECT c.customerNumber,
       c.customerName,
       p.amount
FROM classicmodels.customers c
         JOIN classicmodels.payments p
              ON c.customerNumber = p.customerNumber
WHERE p.amount = (SELECT MIN(amount) FROM classicmodels.payments);
