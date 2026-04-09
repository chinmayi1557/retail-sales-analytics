CREATE TABLE retail_sales (
    transaction_id    INT PRIMARY KEY,
    sale_date         DATE,
    customer_id       VARCHAR(20),
    gender            VARCHAR(10),
    age               INT,
    product_category  VARCHAR(50),
    quantity          INT,
    price_per_unit    DECIMAL(10,2),
    total_amount      DECIMAL(10,2)
);

COPY retail_sales(transaction_id, sale_date, customer_id, gender, age, product_category, quantity, price_per_unit, total_amount)
FROM 'C:\pavan\retail_sales_dataset.csv'
DELIMITER ','
CSV HEADER;

SELECT * FROM retail_sales LIMIT 10;
SELECT COUNT(*) FROM retail_sales;

--Total Revenue Generated
SELECT SUM(total_amount) AS total_revenue
FROM retail_sales;

--Monthly Sales Trend
 SELECT 
    TO_CHAR(sale_date, 'YYYY-MM') AS month,
    SUM(total_amount) AS monthly_revenue,
    COUNT(*) AS total_orders
FROM retail_sales
GROUP BY TO_CHAR(sale_date, 'YYYY-MM')
ORDER BY month;

--Top Performing Product Categories
 SELECT 
    product_category,
    SUM(total_amount) AS revenue,
    SUM(quantity) AS units_sold
FROM retail_sales
GROUP BY product_category
ORDER BY revenue DESC;

--Sales by Gender
 SELECT 
    gender,
    COUNT(*) AS total_orders,
    SUM(total_amount) AS total_revenue,
    ROUND(AVG(total_amount), 2) AS avg_order_value
FROM retail_sales
GROUP BY gender;

--Age Group Analysis
 SELECT 
    CASE 
        WHEN age BETWEEN 18 AND 25 THEN '18-25'
        WHEN age BETWEEN 26 AND 35 THEN '26-35'
        WHEN age BETWEEN 36 AND 50 THEN '36-50'
        ELSE '50+' 
    END AS age_group,
    COUNT(*) AS total_customers,
    SUM(total_amount) AS total_revenue
FROM retail_sales
GROUP BY age_group
ORDER BY total_revenue DESC;

--Best Sales Day of the Week
 SELECT 
    TO_CHAR(sale_date, 'Day') AS day_of_week,
    SUM(total_amount) AS revenue,
    COUNT(*) AS orders
FROM retail_sales
GROUP BY TO_CHAR(sale_date, 'Day')
ORDER BY revenue DESC;

--Average Order Value by Category
 SELECT 
    product_category,
    ROUND(AVG(total_amount), 2) AS avg_order_value,
    ROUND(AVG(quantity), 2) AS avg_quantity
FROM retail_sales
GROUP BY product_category;

--High Value Transactions (Above Average)
 SELECT *
FROM retail_sales
WHERE total_amount > (SELECT AVG(total_amount) FROM retail_sales)
ORDER BY total_amount DESC;

--Top 10 Customers by Spending
 SELECT 
    customer_id,
    COUNT(*) AS total_orders,
    SUM(total_amount) AS total_spent,
    ROUND(AVG(total_amount), 2) AS avg_spent
FROM retail_sales
GROUP BY customer_id
ORDER BY total_spent DESC
LIMIT 10;

-- Year-wise Revenue Comparison
 SELECT 
    EXTRACT(YEAR FROM sale_date) AS year,
    SUM(total_amount) AS total_revenue,
    COUNT(*) AS total_orders,
    ROUND(AVG(total_amount), 2) AS avg_order_value
FROM retail_sales
GROUP BY EXTRACT(YEAR FROM sale_date)
ORDER BY year;

SELECT current_database();