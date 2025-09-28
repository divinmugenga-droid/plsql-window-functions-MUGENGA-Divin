# PL/SQL Window Functions - Mugenga Divin

## 📋 Problem Statement

**Business Context:**  
Simba Supermarket, a grocery chain operating across several regions in Rwanda, wants to strengthen its sales and purchasing strategies. The Marketing and Sales departments plan to analyze sales data from different branches to identify opportunities for targeted promotions and better decision-making.  

**Data Challenge:**  
Although Simba records product sales by region, the current reports mainly show totals and do not reveal deeper insights. The Marketing and Sales team needs to discover the top-selling products per branch, seasonal sales trends, and customer spending tiers. They also require visibility into month-to-month changes (whether sales are increasing or declining) to support accurate restocking and promotion planning.  

**Expected Outcome:**  
The analysis will identify top-selling products by region, generate three-month moving averages to support inventory planning, and segment customers into spending tiers for targeted promotions. These insights will help Simba Supermarket allocate resources effectively and design data-driven marketing campaigns.  

---

## ✅ Success Criteria

To ensure the analysis is measurable and aligned with the goals, I defined the following five objectives:  

1. **Top 5 products per branch and quarter** → using `RANK()` to support targeted promotions in regions like Kigali, Musanze, and Huye.  
2. **Running monthly sales totals per branch** → using `SUM() OVER()` to track cumulative sales progress and long-term trends.  
3. **Month-over-month growth in sales** → using `LAG()` and `LEAD()` to identify increases or declines in product and branch performance.  
4. **Customer segmentation into quartiles** → using `NTILE(3)` to classify customers by total spending, supporting loyalty programs and personalized marketing.  
5. **Three-month moving averages of sales** → using `AVG() OVER()` to smooth out fluctuations and guide restocking decisions.  

---

## 📚 Database Schema

Here's how my database is structured:

- **customers**  
  - `customer_id` (PK)  
  - `name`  
  - `region`  

- **products**  
  - `product_id` (PK)  
  - `name`  
  - `category`  

- **transactions**  
  - `transaction_id` (PK)  
  - `customer_id` (FK → customers)  
  - `product_id` (FK → products)  
  - `sale_date` (DATE)  
  - `amount` (INT)  

### 🔗 Entity Relationship Diagram
![ER Diagram](./screenshots/ER%20diagram.png)

I built sample data for several months and several customers and products so the queries would show trends, gaps, and growth.

---

## 📁 SQL Scripts

### 🔄 Moving Average Queries
- [3-Month Moving Average using RANGE Frame](./sql/--%20AVG%20OF%203%20MONTHS%20USING%20RANGE%20FRAME.sql) 📊 [View Results](./screenshots/--%20AVG%20OF%203%20MONTHS%20USING%20RANGE%20FRAME.png)  
  **Interpretation:** Using `RANGE` gave me smoother averages across calendar months. It felt more realistic because it accounted for time gaps, making it easier to see continuous trends even when some months had no sales.  

- [3-Month Moving Average using ROWS Frame](./sql/--%20AVG%20OF%203%20MONTHS%20USING%20ROWS%20FRAME.sql) 📊  
  [View Results 1](./screenshots/--%20AVG%20OF%203%20MONTHS%20USING%20ROWS%20FRAME_1.png) | 
  [View Results 2](./screenshots/--%20AVG%20OF%203%20MONTHS%20USING%20ROWS%20FRAME_2.png) | 
  [View Results 3](./screenshots/--%20AVG%20OF%203%20MONTHS%20USING%20ROWS%20FRAME_3.png)

**Interpretation:** With `ROWS`, the average strictly followed the number of rows in the dataset. I noticed that gaps in sales were ignored, which sometimes made results jumpy, but it clearly showed performance based only on actual recorded activity.

---

### 📊 MIN/MAX Analysis
- [MIN using ROWS Frame](./sql/1️⃣%20MIN%20using%20ROWS%20FRAME.sql) 📊 [View Results](./screenshots/1️⃣%20MIN%20using%20ROWS%20FRAME.png)  
  **Interpretation:** This showed me the lowest sales value each product had reached so far. It helped me quickly spot products that struggled early and whether they bounced back later.  

- [MIN using RANGE Frame (numeric month)](./sql/2️⃣%20MIN%20using%20RANGE%20FRAME%20(numeric%20month).sql) 📊 [View Results](./screenshots/2️⃣%20MIN%20using%20RANGE%20FRAME%20(numeric%20month).png)  
  **Interpretation:** With `RANGE`, the minimum felt more like a continuous timeline check rather than row-by-row. It highlighted sustained low-performing periods instead of just single drops.  

- [MAX using ROWS Frame](./sql/3️⃣%20MAX%20using%20ROWS%20FRAME.sql) 📊 [View Results](./screenshots/3️⃣%20MAX%20using%20ROWS%20FRAME.png)  
  **Interpretation:** Tracking the peak sales per product helped me see when each product “hit its best month.” The `ROWS` approach made it clear which exact months set the benchmark.  

- [MAX using RANGE Frame (numeric month)](./sql/4️⃣%20MAX%20using%20RANGE%20FRAME%20(numeric%20month).sql) 📊 [View Results](./screenshots/4️⃣%20MAX%20using%20RANGE%20FRAME%20(numeric%20month).png)  
  **Interpretation:** Here the maximum grew in a more gradual way, reflecting the timeline more naturally. It gave me a broader view of when products kept improving or reached a plateau.  

---

### 🧭 Navigation Functions
- [LAG - Month-to-Month Growth](./sql/LAG.sql) 📊 [View Results](./screenshots/LAG.png)  
  **Interpretation:** LAG let me directly compare each month with the one before it. I could see clear rises and falls, and the percentages made it obvious when a product suddenly dipped.  

- [LEAD - Next-Month Growth](./sql/LEAD.sql) 📊 [View Results](./screenshots/LEAD.png)  
  **Interpretation:** With LEAD, I could look “forward” instead of back. It made me think about forecasting — I could see whether the current month’s performance was leading into growth or decline.  

---

### 📈 Ranking & Distribution
- [NTILE - Customer Revenue Quartiles](./sql/NTILE.sql) 📊 [View Results](./screenshots/NTILE.png)  
  **Interpretation:** Dividing customers into quartiles showed me that only a few high spenders made up most of the revenue.

- [RANKING - Top Customer Analysis](./sql/RANKING.sql) 📊 [View Results](./screenshots/RANKING.png)  
  **Interpretation:** Ranking customers was eye opening because it wasn’t just about who was first — I saw ties, gaps, and how percent rank placed customers in context.  

---

### ➕ Aggregate Functions
- [SUM OVER ROWS vs RANGE Frame](./sql/SUM()%20OVER()%20ROWS%20VS%20RANGE%20FRAME.sql) 📊 [View Results](./screenshots/SUM()%20OVER()%20ROWS%20VS%20RANGE%20FRAME.png)  
  **Interpretation:** Comparing `ROWS` vs `RANGE` made me realize they behave almost the same in a clean dataset, but when there are irregular sales dates, the difference becomes important. `RANGE` sticks to the timeline while `ROWS` just counts data points.  

---

### 🗃️ Database Setup & Sample Data
- [Create Tables](./sql/creating%20tables.sql) 📊 [View Table Structure](./screenshots/creating%20tables.png)  
- [Insert Sample Data](./sql/insertions%20in%20customers.sql) 📊 [Customers Data](./screenshots/insertions%20in%20customers.png) | [Products Data](./screenshots/insertions%20in%20products.png) | [Transactions Part 1](./screenshots/insertions%20in%20transactions_1.png) | [Transactions Part 2](./screenshots/insertions%20in%20transactions_2.png) | [Transactions Part 3](./screenshots/insertions%20in%20transactions_3.png)  

**Interpretation:**  
Setting up the tables and inserting sample data gave me a realistic foundation to test the window functions. By spreading transactions across different customers, products, and months, I could clearly see patterns like seasonal fluctuations and differences between heavy and light spenders. The multiple transaction screenshots also reminded me that real-world data is never “clean” — it often comes in parts, and analysis has to account for that.  

---

## 🔍 Overall Insights & Interpretation

- The **ranking** scripts showed that a small number of customers contribute a large share of the revenue.  
- Aggregate queries taught me how different window frames (`ROWS` vs `RANGE`) really change the story when data is irregular.  
- **Navigation functions** like LAG and LEAD gave me practical ways to measure growth and decline — I actually felt like I was doing real business analysis here.  
- **Distribution functions** made me see customer revenue in layers: the top spenders, the middle group, and the small buyers.  

---

## ✅ How to Run Everything

1. Clone this repo.  
2. Run the schema creation script (`sql/create_tables.sql`).  
3. Run the data insertion script (`sql/insert_data.sql`).  
4. Run each of the query scripts in order (ranking, aggregate, navigation, distribution).  
5. Compare your results with the screenshots in `/screenshots/`.  

---

## ⚠️ Lessons Learned / Challenges

- Understanding `RANGE` with dates was tough at first, but I learned to transform months into numeric values.  
- Handling months with no sales was crucial — otherwise moving averages were misleading.  
- CASE expressions and window frames sometimes threw syntax errors, but I got more confident fixing them.  
- Recursive CTEs were initially confusing, especially for generating continuous date ranges, but I learned how they can fill in missing months and make window functions more accurate.  

---

## 🔗 References

- My course lecture notes on PL/SQL / SQL window functions / SQL Joins  
- Oracle Corporation. (2025). *MySQL 8.4 Reference Manual: 12.21 Window Functions*.  
  MySQL Documentation. Retrieved from [https://dev.mysql.com/doc/refman/8.4/en/window-functions.html](https://dev.mysql.com/doc/refman/8.4/en/window-functions.html)  
- stackoverflow.com. (2020, February 19). *Difference between “ROWS BETWEEN” and “RANGE BETWEEN” in Presto window function*.  
  Retrieved from [https://stackoverflow.com/questions/60302379/difference-between-rows-between-and-range-between-in-presto-window-functio](https://stackoverflow.com/questions/60302379/difference-between-rows-between-and-range-between-in-presto-window-functio)  
- MySQL Official Documentation. *Window Functions*. Retrieved from [https://dev.mysql.com/doc/refman/8.0/en/window-functions.html](https://dev.mysql.com/doc/refman/8.0/en/window-functions.html)  
- MySQL Official Documentation. *Window Function Frame Specification*. Retrieved from [https://dev.mysql.com/doc/refman/8.1/en/window-functions-frames.html](https://dev.mysql.com/doc/refman/8.1/en/window-functions-frames.html)  
- LearnSQL. *Difference Between ROWS and RANGE in Window Functions*. Retrieved from [https://learnsql.com/blog/difference-between-rows-range-window-functions/](https://learnsql.com/blog/difference-between-rows-range-window-functions/)  
- GeeksforGeeks. *MySQL Window Functions*. Retrieved from [https://www.geeksforgeeks.org/mysql-window-functions/](https://www.geeksforgeeks.org/mysql-window-functions/)  
- Mode Analytics. *SQL Window Functions Tutorial*. Retrieved from [https://mode.com/sql-tutorial/sql-window-functions/](https://mode.com/sql-tutorial/sql-window-functions/)  
- Bluetick Consultants. *Advanced SQL Part 1 — Window Functions (ROWS, RANGE and groups)*. Retrieved from [https://bluetickconsultants.medium.com/advanced-sql-part-1-window-functions-rows-range-and-groups-1db4a3a93a4c](https://bluetickconsultants.medium.com/advanced-sql-part-1-window-functions-rows-range-and-groups-1db4a3a93a4c)  
- Reintech Media. *Understanding SQL ROW and RANGE Window Frames*. Retrieved from [https://reintech.io/blog/understanding-sql-row-and-range-window-frames](https://reintech.io/blog/understanding-sql-row-and-range-window-frames)  
- StrataScratch. *The Ultimate Guide to SQL Window Functions*. Retrieved from [https://www.stratascratch.com/blog/the-ultimate-guide-to-sql-window-functions/](https://www.stratascratch.com/blog/the-ultimate-guide-to-sql-window-functions/)  
- Percona Blog. *Window Functions in MySQL 8.0*. Retrieved from [https://www.percona.com/blog/window-functions-in-mysql-8-0/](https://www.percona.com/blog/window-functions-in-mysql-8-0/)  
- dbdiagram.io. *Database Diagram Tool*. Retrieved from [https://dbdiagram.io](https://dbdiagram.io)  
- Web Dev Simplified. *The Only Markdown Crash Course You Will Ever Need* [YouTube video]. Retrieved from [https://www.youtube.com/watch?v=_PPWWRV6gbA](https://www.youtube.com/watch?v=_PPWWRV6gbA)  

---

## 👍 Final Thoughts

Doing this project felt more than “just writing SQL.” It pushed me to think like an analyst: what questions to ask, how to model data, and how to interpret results.  

I now feel confident not just in writing window functions, but in **choosing the right tool for the right question**.

---

## 📝 Integrity Statement  

I, **Mugenga Divin**, hereby declare that this project is my own original work carried out for academic purposes.  
All external sources (documentation, tutorials, articles, and videos) have been properly acknowledged in the references section.  
This work has not been copied, shared, or submitted elsewhere, and I take full responsibility for its authenticity.  
