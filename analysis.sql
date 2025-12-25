sql/
analysis.sql
-- =====================================================
-- FILE        : analysis.sql
-- PROJECT     : Sales Data Analysis
-- DESCRIPTION : Exploratory Data Analysis and Insights
-- =====================================================

-- =====================================================
-- Total Orders
select count(distinct order_id) as total_orders
from updated_sales;
-- Amount: 6350
-- =====================================================

-- =====================================================
-- Total Revenue
select
round(sum(quantity_ordered * price_each), 2) as total_revenue
from updated_sales;
-- Amount: 3380300
-- =====================================================

-- =====================================================
-- Total Quantity Sold
select sum(quantity_ordered) as total_units_sold
from updated_sales;
-- Amount: 6467
-- =====================================================

-- =====================================================
-- Revenue per Month
select
date_format(order_date, '%Y-%m') as month,
round(sum(quantity_ordered * price_each), 2) as revenue
from updated_sales
group by month
order by month;
-- Result:  2019-04 2056750
            2019-05 6300
            2019-08 1316950
            2019-09 300
-- =====================================================

-- =====================================================
-- Revenue by Hour
select
hour(order_date) as hour,
round(sum(quantity_ordered * price_each), 2) as revenue
from updated_sales
group by hour
order by hour;
-- Result: hour	revenue
            0	60500
            1	45550
            2	18150
            3	21750
            4	192000
            5	22800
            6	49150
            7	77000
            8	125500
            9	169600
            10	190750
            11	223850
            12	246500
            13	193600
            14	208500
            15	196200
            16	187950
            17	183550
            18	209300
            19	244000
            20	228500
            21	203400
            22	153750
            23	101250
-- =====================================================

-- =====================================================
-- Top 10 Products by Revenue
select
product,
round(sum(quantity_ordered * price_each), 2) as revenue
from updated_sales
group by product
order by revenue desc
limit 10;
-- Result:        product	             revenue
            Macbook Pro Laptop	        1275000.00
            iPhone	                    789600.00
            Google Phone	            559200.00
            Apple Airpods Headphones	376800.00
            Flatscreen TV	            234900.00
            Vareebadd Phone	            144800.00
-- =====================================================

-- =====================================================
-- Top 10 Products by Quantity Sold
select
product,
sum(quantity_ordered) as total_units
from updated_sales
group by product
order by total_units desc
limit 10;
-- Result:          product	                total_units
            Apple Airpods Headphones	        2512
                    iPhone	                    1128
                 Google Phone	                 932
                Flatscreen TV	                 783
              Macbook Pro Laptop	             750
                Vareebadd Phone	                 362
-- =====================================================

-- =====================================================
-- Revenue by City
select
substring_index(substring_index(`Purchase Address`, ',', 2), ',', -1) as city,
round(sum(quantity_ordered * price_each), 2) as revenue
from updated_sales
group by city
order by revenue desc;
-- Result:          city                revenue
                San Francisco	       797500
                Los Angeles	           540050
                New York City	       458250
                Boston	               350400
                Atlanta	               283850
                Seattle	               271000
                Dallas	               247650
                Portland	            47450
                Austin	               184150
-- =====================================================