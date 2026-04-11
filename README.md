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

Report:

(1)Expiring Soon: 

[Expected Result]: Organic Milk, Fresh Spinach
[Business Action]: Trigger 50% Discount

(2)Dead Stock: 

[Expected Result]: Fresh Spinach, Dead Stock Apple 
[Business Action]: Discontinue or Relocate

(3)Category Revenue: 

[Expected Result]: Beverages ($25.00)
[Business Action]: Increase Shelf Space

---

## 📸 Project Demo

### **Reports in Action**
Below is a walkthrough of the database executing the business intelligence reports.

#### **1. Automated Analysis Results**
![Analysis Dashboard](screenshots/Max_revenue_prod.png)
![Stock details Dashboard](screenshots/expiring_goods.png)
![Stock Analysis Dashboard](screenshots/Dead_Stock.png)
*Visualizing the Expiring Soon, Dead Stock, and Revenue reports in VS Code.*

#### **2. Database Schema & Tables**
![Database Structure](screenshots/data_struct_organization.png)
*Showing the relational structure between Categories, Products, and Transactions.*

### **Video Walkthrough**

[Watch the Demo Video](https://www.loom.com/share/af14268f94244e50a6b82e8a71f764bc)