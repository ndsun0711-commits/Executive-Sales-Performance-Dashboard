Create database business_analytics_portfolio;
Use business_analytics_portfolio;
Drop table if exists orders;
Create table orders (
	row_id INT,
    order_id VARCHAR(50),
    order_date DATE,
    ship_date DATE,
    ship_mode VARCHAR(50),
    customer_id VARCHAR(50),
    customer_name VARCHAR(100),
    segment VARCHAR(50),
    country_region VARCHAR(50),
    city VARCHAR(100),
    state_province VARCHAR(100),
    postal_code VARCHAR(20),
    region VARCHAR(50),
    product_id VARCHAR(100),
    category VARCHAR(50),
    sub_category VARCHAR(50),
    product_name VARCHAR(255),
    sales DECIMAL(12,2),
    quantity INT,
    discount DECIMAL(5,2),
    profit DECIMAL(12,2),
    shipping_days INT,
    profit_margin DECIMAL(10,4),
    order_year INT,
    order_month VARCHAR(20),
    order_month_number INT,
    order_quarter VARCHAR(10),
    average_selling_price DECIMAL(12,2)
);
SET GLOBAL local_infile = 1;
SHOW GLOBAL VARIABLES LIKE 'local_infile';
Load data local infile 'C:/Users/nidis/OneDrive/Desktop/Projects/01_Executive_Sales_Dashboard/Data/Clean_Data/orders_clean.csv'
into table orders
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;

SELECT 
    region,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    round(SUM(profit) / SUM(sales),4) AS profit_margin
FROM orders
GROUP BY region
ORDER BY profit_margin DESC;

Select
	region,
    round(avg(discount), 4) as average_discount
from orders
group by region
order by average_discount Desc;

SELECT
    region,
    category,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    ROUND(SUM(profit) / SUM(sales), 4) AS profit_margin
FROM orders
GROUP BY
    region,
    category
ORDER BY
    region,
    total_profit DESC;
    
Select
	region,
    segment,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    ROUND(SUM(profit) / SUM(sales), 4) AS profit_margin
from orders
group by
	region,
    segment
order by
	region,
    profit_margin DESC;
    
Select 
	discount,
    count(order_id) as Number_of_orders,
    round(avg(sales),2) as average_sales,
    round(avg(profit),2) as average_profit,
    round(avg(profit_margin),4) AS average_profit_margin
from orders
group by discount
order by discount ASC;
    