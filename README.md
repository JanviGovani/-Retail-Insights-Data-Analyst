🛒 RetailPulse: Real-Time Inventory & Sales Insights

A SQL-based analytical engine designed for grocery retail management. This project identifies critical business risks such as expiring high-volume stock and dead stock while providing high-level revenue analytics across categories.

📊 Business Insights Provided

The system executes three key reports essential for retail operations:

Risk Mitigation: Identifies products with >50 units expiring within 7 days (e.g., Organic Milk).

Inventory Optimization: Detects "Dead Stock"—products that haven't recorded a single sale in over 30 days.

Financial Performance: Ranks categories (Dairy, Produce, Bakery, etc.) by total revenue generated.

🏗️ Database Architecture

The project utilizes a relational schema with enforced referential integrity:

Categories: Product classification.

Products: Inventory tracking with StockCount and ExpiryDate.

SalesTransactions: Real-time sales logging linked via ProductID.

🛠️ Tech Stack

Database: MySQL / MariaDB

Editor: VS Code

Extension: MySQL (Weijan Chen)

🚀 How to Run

Open retail_insights.sql in VS Code.

Connect to your local MySQL instance.

Execute the script using "Run All SQL Statements".

View results in the Result(RO) tabs.

📈 Sample Output Logic

Report              Expected Result                 Business Action
Expiring Soon       Organic Milk, Fresh Spinach     Trigger 50% Discount
Dead Stock          Dead Stock Apple                Discontinue or Relocate
Category Revenue    Beverages ($25.00)              Increase Shelf Space