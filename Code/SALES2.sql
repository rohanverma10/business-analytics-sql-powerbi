use sales;

select * from sales_orders;
select * from sales_data;
select * from products;
select * from customers;

# MERGING PRODUCT TABLE AND SALES_DATA TABLE BASED ON PRODUCT_NAME 
SELECT products.Index, products.Product_Name, sales_data.Budgets 
FROM products 
JOIN sales_data 
ON products.Product_Name = sales_data.Product_Name;

# TOTAL SALES FOR EACH CUSTOMERS
SELECT Customer_Index, SUM(Total_Sale) AS TotalSale 
FROM sales_orders 
GROUP BY Customer_Index;

# TOP CUSTOMER BY SALE
SELECT customers.Customer_Index, Customer_Names, SUM(Total_Sale) AS TotalSale 
FROM sales_orders 
JOIN customers 
ON sales_orders.Customer_Index = customers.Customer_Index 
GROUP BY Customer_Index 
ORDER BY TotalSale DESC LIMIT 1;

# CUSTOMERS WHO BOUGHT THE MOST EXPENSIVE PRODUCT
SELECT MAX(Unit_Price) FROM sales_orders;        #MAX(Unit_Price) = 6566
SELECT * FROM customers 
WHERE Customer_Index IN (SELECT Customer_Index FROM sales_orders WHERE Unit_Price = (SELECT MAX(Unit_Price) FROM sales_orders)); 

# TOTAL QUANTITY ORDERED FOR EACH PRODUCT
SELECT * from sales_orders;
select * from products;
SELECT Product_Name, SUM(Order_Quantity) 
FROM products 
JOIN sales_orders 
ON products.Index = sales_orders.Product_Index 
GROUP BY Product_Name;

# TOTAL SALE FOR EACH COUNTRY
select * from regions;
SELECT Country, SUM(Total_Sale) AS Total_Sales 
FROM sales_orders 
JOIN regions 
ON sales_orders.Region_Index = regions.Index 
GROUP BY Country 
ORDER BY Total_Sales DESC;

# NO. OF PRODUCTS PER CHANNEL
SELECT Channel, COUNT(DISTINCT Product_Index) AS Total_Products 
FROM sales_orders 
GROUP BY Channel;

# TOTAL SALES QUANTITY SOLD PER COUNTRY, FOR WHOLESALE
select * from sales_orders;
SELECT Country, Channel, SUM(Order_Quantity) AS Total_Order_Quantity 
FROM sales_orders 
JOIN
regions 
ON sales_orders.Region_Index = regions.Index 
where Channel="Wholesale" 
GROUP BY Country, Channel 
HAVING Total_Order_Quantity>1000;

# AVERAGE UNIT PRICE & UNIT COST FOR EACH PRODUCT FOR WAREHOUSE GUT930
select * from sales_orders;
select * from products;
SELECT Warehouse_Code, Product_Name, ROUND(AVG(Unit_Cost),2) Average_UnitCost, ROUND(AVG(Unit_Price),2) AS Average_UnitPrice 
FROM sales_orders 
JOIN products 
ON sales_orders.Product_Index = products.Index 
WHERE Warehouse_Code= "GUT930" 
GROUP BY Product_Name;

# AVERGAE UNIT PRICE & COST FOR PRODUCT 1 TO 5 AND FOR CHANNEL WHOLESALE AND WAREHOUSE NXH382 AND AXW291
SELECT Channel, Warehouse_Code, Product_Name, AVG(Unit_Price), AVG(Unit_Cost) 
FROM sales_orders 
JOIN products
ON sales_orders.Product_Index = products.Index 
WHERE Product_Name IN("Product 1","Product 2","Product 3","Product 4","Product 5")
AND Channel = "Wholesale"
AND Warehouse_Code IN("NXH382","AXW291")
GROUP BY Channel, Warehouse_Code, Product_Name;

# TOTAL COUNTRIES ORDERING EACH PRODUCT ALONG WITH TOTAL SALE
select * from sales_orders;
select * from products;
select * from regions;
SELECT Product_Name, COUNT(DISTINCT Country), SUM(Total_Sale)
FROM sales_orders
JOIN products
ON sales_orders.Product_Index = products.Index
JOIN regions
ON sales_orders.Region_Index = regions.Index
GROUP BY Product_Name;

# LONDON AND BERLIN'S CUSTOMER LIST AND TOTAL SALE
select * from sales_orders;
select * from customers;
select * from regions;
SELECT City, Customer_Names, SUM(Total_Sale)
FROM sales_orders
JOIN customers
ON sales_orders.Customer_Index = customers.Customer_Index
JOIN regions
ON sales_orders.Region_Index = regions.Index
WHERE City IN ("LONDON","BERLIN")
GROUP BY City, Customer_Names;

# CATEGORISING EACH CITY BASED ON TOTAL SALE
SELECT City, SUM(Total_Sale) AS Total_Sales,
CASE
  WHEN Total_Sale < 30000 THEN "Low Sale"
  WHEN Total_Sale < 50000 THEN "Mid Sale"
  ELSE "High Sale"
END AS SalesCategory
FROM sales_orders
JOIN regions
ON sales_orders.Region_Index = regions.Index
GROUP BY City, SalesCategory;

# PRODUCTS WITH PRICE HIGHER THEN AVERAGE PRICE
#AVG(Unit_Price) = 2284.38
SELECT Product_Index, Unit_Price 
FROM sales_orders
WHERE Unit_Price > (SELECT AVG(Unit_Price) FROM sales_orders)
ORDER BY Unit_Price DESC;

# RANKING PRODUCTS BASED ON TOTAL SALE
SELECT Product_Index, Total_Sale, 
DENSE_RANK() OVER(ORDER BY Total_Sale DESC) AS Sales_Rank
FROM sales_orders;
