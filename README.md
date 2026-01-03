# 📊 Business Analysis - European Countries Sales Data  
End-to-end sales data analysis project using SQL for data modeling and analysis, and Power BI for interactive dashboard creation and business insights.  

---

## 📌 Overview  

This project demonstrates a complete data analytics workflow starting from raw Excel datasets, importing and modeling them in SQL, performing data analysis using SQL queries, and finally visualizing key business insights through an interactive Power BI dashboard.  
The objective is to showcase strong fundamentals in **SQL querying, relational data modeling, and data visualization**.  

---

## ❓ Problem Statement    

- The business lacked a centralized and structured view of sales data, which was scattered across multiple Excel files, making performance tracking and insight generation inefficient.   
- The business required a consolidated and structured view of sales data across customers, products, and regions.  
- Determine customers, products, regions contribution to Total Revenue.  
- Determine Customers contributions to sales and profits.  

---

## 📂 Dataset  

### What it was:  

- Total **5 Excel datasets**  
- Data includes:  
  - Sales transactions  
  - Customer information  
  - Product details  
  - Regional data  
  - Order-level metrics  

### What was done:  
- Imported all Excel datasets into SQL  
- Designed relational schema using **Primary Keys and Foreign Keys**  
- Developed SQL queries to solve business-driven analytical problems and extract actionable insights  
- Ensured data consistency and integrity  
- Prepared data for analytical queries and visualization  

---

## 🛠 Tools & Technologies  

- **MySQL** – Data modeling, joins, aggregations, analysis & database environment  
- **Power BI** – Interactive dashboard and visualization  
- **Excel** – Raw data source  
- **GitHub** - Version control and project documentation  

---

## 📁 Project Structure

```text
business-analysis-sql-powerbi/
│
├── README.md
├── .gitignore
│
├── Code/
│   └── sales2.sql
│
├── Dashboard/
│   └── PowerBI_Dashboard.pbix
│
├── data/
│   ├── customers.csv
│   ├── products.csv
│   ├── regions.csv
│   ├── sales_data.csv
│   └── sales_orders.csv
│
├── images/
│   └── dashboard.png
│
├── Schema/
│   ├── schema.sql
│   └── schema.pdf
└── full_database_with_data.sql
```

---

## ⚙️ Methods Used

- Data import and transformation in SQL  
- Relational schema design  
- SQL Operations:  
  - SELECT statements  
  - INNER / LEFT JOINs
  - Aggregations and grouping
  - Filtering, ordering and sorting
  - Validation of query outputs
  - SQL database connection with Power BI
- Power BI Operations:  
  - DAX (KPIs)
  - Table creation, aggregation
  - Creating Relationship
  - Dashboard development and refinement  

---

## 🔍 Key Insights

**Evaluated/Analyzed:**  
- Top-performing products and regions
- Overall sales trends over time
- Customer contribution to total revenue
- Customer who bought the most expensive product
- Total quantity ordered for each product
- Total sales for each country
- Number of products per channel
- Total sale quantity sold per country, for wholesale channel
- Average unit price \& unit cost for each product for warehouse GUT930
- Average unit price \& unit cost for product 1 to 5 and for channel wholesale and warehouse NXH382 \& AXW291  
- Total countries ordering each product along with Total sale  
- London \& Berlin's customer list and total sale  
- Categorising each city based on total sale  
- Products with price higher then average price  
- Ranking products based on total sale  

---

## 📈 Dashboard / Output

**Sales And Profit Analysis Dashboard**  

### Dashboard Highlights:  
- KPIs(Total Sales, Total Orders, Total Customers, Total Quantity Sold)  
- Sales & Profit trend analysis   
- Top customers & Products contribution to revenue  
- Count of orders ordered in a lot of 6,11,9,5,8,7,10&12 quantity  
- Interactive slicers and filters  

### Dashboard Preview  

![Sales And Profit Analysis Dashboard](images/dashboard.png) 

---

## ▶️ How to Run This Project

1. Import `full_database_with_data.sql` into your SQL environment  
  *(This recreates the complete database including schema and data)*  
2. Review SQL analysis queries in  `Code/SALES2.sql`  
3. Open the Power BI dashboard file  (`.pbix`)  
4. Update database connection credentials if required  
5. Refresh data to load SQL results into Power BI  

---

## ✅ Results & Conclusion

This project successfully transforms raw sales data into structured, analyzable information using SQL and presents meaningful business insights through Power BI dashboards.   
It demonstrates hands-on experience in **data modeling, SQL-based analysis, and data visualization**, closely aligning with real-world data analyst roles.  

---

## 🚀 Future Work

- Implement advanced SQL views and stored procedures  
- Automate data refresh in Power BI  
- Add predictive and trend forecasting analysis  
- Enhance dashboards with drill-through and tooltips  

---

## 👤 Author & Contact

**Rohan Verma**  
* 📧 Email: vermarohan92571@gmail.com  
* 🔗 [LinkedIn](https://www.linkedin.com/in/rohan-verma-2011291ab/)  



