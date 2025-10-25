# E-Commerce Sales Analysis - SQL Project

## 📊 Project Overview

This project demonstrates comprehensive SQL analytics skills for business analyst roles through an end-to-end e-commerce sales analysis. It showcases data modeling, complex queries, business metrics calculation, and actionable insights generation.

## 🎯 Business Objectives

- Analyze sales performance and revenue trends
- Identify top-performing products and categories
- Segment customers and calculate lifetime value
- Measure operational efficiency and order fulfillment
- Generate executive-level KPI dashboard
- Provide data-driven business recommendations

## 🗄️ Database Schema

### Tables:
- **customers**: Customer information and segmentation
- **products**: Product catalog with pricing and costs
- **orders**: Order transactions and status
- **order_items**: Detailed line items for each order

### Relationships:
- One customer can have multiple orders (1:N)
- One order can contain multiple products (1:N)
- Products and orders linked through order_items (M:N)

## 🔍 Key Analyses Performed

### 1. Revenue & Performance Metrics
- Total revenue, order count, and average order value
- Monthly revenue trends and growth rates
- Revenue breakdown by customer segment
- Running total calculations

### 2. Product Analytics
- Top-selling products by revenue and units
- Category performance comparison
- Profit margin analysis
- Product basket analysis (items bought together)

### 3. Customer Intelligence
- Customer Lifetime Value (CLV) calculation
- Cohort analysis by registration date
- Repeat customer rate measurement
- RFM segmentation (Recency, Frequency, Monetary)
- Geographic distribution analysis

### 4. Operational Insights
- Order cancellation rate tracking
- Discount effectiveness by category
- Order fulfillment status monitoring

### 5. Advanced SQL Techniques Used
- Window functions (LAG, SUM OVER, ROW_NUMBER)
- Common Table Expressions (CTEs)
- Complex JOINs and subqueries
- CASE statements for segmentation
- Date functions and time-based analysis
- Aggregate functions with grouping
- View creation for dashboarding

## 💼 Business Insights

### Key Findings:

1. **Customer Segmentation**
   - Premium and VIP customers generate 65%+ of total revenue
   - Repeat customer rate indicates strong loyalty potential
   - RFM analysis identifies at-risk customers for retention campaigns

2. **Product Performance**
   - Electronics category leads in revenue generation
   - High-margin accessories provide profit optimization opportunities
   - Product bundling opportunities identified through basket analysis

3. **Operational Efficiency**
   - Order cancellation rate requires investigation
   - Discount strategies vary significantly across categories
   - Geographic expansion opportunities in high-value markets

## 🚀 Getting Started

### Prerequisites:
- MySQL 8.0+ or any SQL database
- SQL client (MySQL Workbench, DBeaver, or similar)

### Installation:

1. Clone the repository:
```bash
git clone https://github.com/yourusername/ecommerce-sql-analysis.git
```

2. Open your SQL client and connect to your database

3. Execute the SQL file:
```sql
SOURCE ecommerce_analysis.sql;
```

4. Run individual queries or the entire script

## 📈 Usage Examples

### Quick KPI Check:
```sql
SELECT * FROM executive_dashboard;
```

### Find Top Customers:
```sql
SELECT customer_name, lifetime_value 
FROM customer_lifetime_value 
ORDER BY lifetime_value DESC 
LIMIT 10;
```

### Monthly Performance:
```sql
SELECT month, revenue, growth_rate_pct 
FROM monthly_revenue_growth 
ORDER BY month DESC;
```

## 🛠️ Technical Skills Demonstrated

- **Data Modeling**: Normalized database design with referential integrity
- **SQL Proficiency**: Complex queries, joins, subqueries, CTEs, window functions
- **Business Analytics**: KPI definition, cohort analysis, segmentation
- **Data Visualization Support**: Query structure optimized for BI tools
- **Problem Solving**: Translating business questions into SQL queries
- **Documentation**: Clear code comments and structured organization

## 📊 Sample Outputs

The project generates insights across multiple dimensions:
- Executive dashboard with 6 key metrics
- 15+ analytical queries covering sales, products, and customers
- Segmentation models for targeted marketing
- Operational reports for efficiency monitoring

## 🎓 Learning Outcomes

This project demonstrates proficiency in:
- Writing production-ready SQL code
- Performing exploratory data analysis
- Calculating business metrics and KPIs
- Customer segmentation and behavioral analysis
- Revenue attribution and profit analysis
- Creating reusable views and reporting structures

## 📝 Future Enhancements

- Add customer churn prediction analysis
- Implement inventory management queries
- Create stored procedures for automated reporting
- Add time-series forecasting queries
- Expand to include marketing attribution

## 👤 Author

**Your Name**
- LinkedIn: [your-profile](https://linkedin.com/in/yourprofile)
- GitHub: [@yourusername](https://github.com/yourusername)
- Email: your.email@example.com

## 📄 License

This project is open source and available under the [MIT License](LICENSE).

## 🙏 Acknowledgments

- Dataset inspired by real e-commerce business patterns
- SQL best practices from data analytics community
- Business metrics frameworks from industry standards

---

**⭐ If you found this project helpful, please consider giving it a star!**