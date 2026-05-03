#  Restaurant Sales Analysis — SQL Project

## What This Repository Demonstrates
A data analysis project exploring customer ordering behaviour, menu performance, and revenue trends for a restaurant using MySQL. The project includes data quality checks, exploratory analysis, and business-driven queries answered through SQL.

---

##  Project Files

| File | Description |
|------|-------------|
| `restaurant_project_update.sql` | Main SQL script containing all queries and analysis |
| `menu_items.csv` | Raw data — menu catalogue with item names, categories, and prices |
| `order_details.csv` | Raw data — individual order line items with dates and times |
| `restaurant_db_data_dictionary.csv` | Field-level descriptions for both tables |
| `restaurant_visuals.pbix` | Power BI dashboard built on top of the query results |

---

##  Database Schema

**`menu_items`**

| Column | Type | Description |
|--------|------|-------------|
| `menu_item_id` | INT | Unique identifier for each menu item |
| `item_name` | VARCHAR | Name of the dish |
| `category` | VARCHAR | Cuisine type (American, Asian, Mexican, Italian) |
| `price` | DECIMAL | Price in USD |

**`order_details`**

| Column | Type | Description |
|--------|------|-------------|
| `order_details_id` | INT | Unique identifier for each order line |
| `order_id` | INT | Groups line items belonging to the same order |
| `order_date` | DATE | Date the order was placed |
| `order_time` | TIME | Time the order was placed |
| `item_id` | INT | Foreign key linking to `menu_items.menu_item_id` |

---

##  Project Objectives

The analysis was broken into three main objectives:

### 1. Menu Exploration
- How many items are on the menu, and what is the price range?
- Which categories have the most dishes?
- What are the average prices per cuisine category?
- What are the most and least expensive items overall and within Italian cuisine?

### 2. Order Activity Analysis
- What is the date range of the orders dataset?
- How many unique orders and total line items were recorded?
- Which orders contained the most items?
- How many orders had more than 12 items?

### 3. Customer & Revenue Insights
- Which items are ordered most and least frequently?
- What are the top 5 highest-spending orders and what did they include?
- Which menu items and categories generate the most revenue?
- How do sales break down by month, time of day (morning/afternoon/evening), and day of the week?

---

##  Key Findings

- **Date range:** 1 January 2023 – 31 March 2023
- **Total order line items:** 12,234 across **5,370 unique orders**
- **Menu size:** 32 items across 4 cuisine categories
- **Most ordered item:** Hamburger (American)
- **Least ordered item:** Chicken Tacos (Mexican)
- **Highest revenue category:** Italian (driven by premium price points)
- **Peak sales period:** Afternoon (12:00–17:00)

---

##  Tools & Techniques

- **MySQL** — data exploration, aggregation, CTEs, views, window-style grouping
- **SQL Features Used:** `JOIN`, `GROUP BY`, `HAVING`, `CTE` (`WITH`), `CASE WHEN`, `CREATE VIEW`, `ALTER TABLE`, `UPDATE`, `ROUND`, date/time functions (`DAYNAME`, `MONTHNAME`)
- **Power BI** — interactive dashboard built on top of the SQL outputs (`.pbix` included)

---

## 🚀 Getting Started

1. Import the two CSV files into a MySQL database named `restaurant_db`:
   - `menu_items.csv` → table `menu_items`
   - `order_details.csv` → table `order_details`

2. Run the SQL script:
   ```sql
   use restaurant_db;
   SOURCE restourant_project_update.sql;
   ```

3. The script will create a reusable view `V_Menu_orders_2` joining both tables, which is referenced throughout the analysis queries.

4. Open `restaurant_visuals.pbix` in Power BI Desktop to explore the dashboard.

---

## Dashboard Visualisations (Power BI)

### Top 5 Most Ordered Items

| Item | Category | Order Count |
|------|----------|-------------|
| Hamburger | American | 622 |
| Edamame | Asian | 620 |
| Korean Beef Bowl | Asian | 588 |
| Cheeseburger | American | 583 |
| French Fries | American | 571 |

### Sales by Menu Category

| Category | Sales | Share |
|----------|-------|-------|
| Asian | 49.46K | 31.07% |
| Mexican | 46.72K | 29.34% |
| Italian | 34.8K | 21.85% |
| American | 28.24K | 17.74% |

### Sales by Time of Day

| Period | Sales |
|--------|-------|
| Afternoon | ~78K |
| Evening | ~73K |
| Morning | ~8K |

### Sales by Day of Week

| Day | Sales |
|-----|-------|
| Monday | 26.01K |
| Friday | 23.71K |
| Thursday | 23.36K |
| Sunday | 23.23K |
| Saturday | 21.17K |
| Wednesday | 19.90K |

### Top 5 Items by Revenue

| Item | Revenue |
|------|---------|
| Korean Beef Bowl | 10.6K |
| Spaghetti & ... | 8.4K |
| Tofu Pad Thai | 8.1K |
| Cheeseburger | 8.1K |
| Hamburger | 8.1K |

### Bottom 5 Items by Revenue

| Item | Revenue |
|------|---------|
| Cheese Que... | 2.4K |
| Hot Dog | 2.3K |
| Chips & Gu... | 2.1K |
| Potstickers | 1.8K |
| Chicken Tacos | 1.5K |

---

## Key Insights

- **Asian cuisine leads** in both order volume and total sales, contributing 31% of overall revenue.
- **Korean Beef Bowl** is the highest-grossing individual item at £10.6K despite not being the most frequently ordered — indicating a strong premium price point.
- **Afternoon and evening are peak trading periods** — staffing, prep, and promotions should be concentrated during these windows. Morning accounts for only ~5% of daily revenue.
- **Monday is the busiest day**; Wednesday records the lowest sales — a candidate for targeted promotions or adjusted operating hours.
- **American category** has the highest-count items (Hamburger, Cheeseburger, French Fries) yet ranks last in category revenue, reflecting lower average price points.
- **Chicken Tacos** is the lowest-performing item by revenue and may benefit from a price review, recipe refresh, or removal from the menu.
- **Orders with more than 12 items** represent large-table or group orders — a potential segment to target with group meal deals or catering packages.

---


## Project Structure

```
restaurant-sales-analysis/
│
├── data/
│   └── restaurant_sales.csv          # Raw dataset
│
├── sql/
│   └── analysis_queries.sql          # All SQL queries used in analysis
│
├── powerbi/
│   └── restaurant_dashboard.pbix     # Power BI report file
│
└── README.md                         # Project documentation (this file)
```


##  Data Source

The raw data was provided as two flat CSV files (`menu_items.csv` and `order_details.csv`) representing a fictional restaurant's menu catalogue and transactional order history for Q1 2023. Field definitions are documented in `restaurant_db_data_dictionary.csv`.

---

##  Author
**Author:** Kwarko Enoch Agyeman 

---

## 📄 Licence

This project is for portfolio and educational purposes.