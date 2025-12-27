# Strategic Profitability & Simulation Engine 

### Summary
![Dashboard Preview](Dashboard_Screenshot.png.png?raw=true)
This project is not just a dashboard; it is a **Decision Support System (DSS)** designed to simulate profitability scenarios in a volatile market. Using **DAX** and **Scenario Parameters**, it allows stakeholders to test pricing and cost strategies before implementing them.

### Technical Stack
* **Database:** SQL Server (Data Cleaning & Modeling)
* **Visualization:** Microsoft Power BI
* **Logic:** DAX (Variables, SWITCH, SUMX Iterators)
* **Analytics:** Pareto Analysis (ABC), Forecasting, Root Cause Analysis

### Key Features
1.  **Dynamic Simulation Engine:**
    * 7-Parameter "What-If" analysis allowing real-time adjustment of Price & Cost across categories (Furniture, Technology, Office Supplies).
    * Calculates `Net Impact` instantly to visualize profit margin sensitivity.

2.  **Inventory Optimization (Pareto/ABC Analysis):**
    * Identified that **products** drive significant revenue (ABC-Classes).
    * Dynamic segmentation to prioritize supply chain resources.

3.  **AI-Powered Analytics:**
    * **Forecasting:** 6-month sales prediction model with confidence intervals.
    * **Root Cause Analysis:** Decomposition Tree to drill down into profit leaks by region,country,city,state,market,the amount of discount,shipping mode,order priorty
        category and sub-category .

### Business Value
This tool empowers managers to move from "Intuition-based" to "Data-driven" decisions, potentially reducing margin risks by visualizing the impact of inflation or supplier cost increases instantly.

### 💻 How to Run This Project
Since this is a portfolio project and I no longer have an active Power BI Service license, a live web link is currently unavailable. However, you can explore the full simulation engine locally:

1.  **Download** the `Strategic_Profitability_Simulation.pbix` file from this repository.
2.  Open it with **Microsoft Power BI Desktop** (Free Download from Microsoft Store).
3.  Navigate to the main dashboard page.

4.  **Interact:** Use the sliders on the left panel to change Price/Cost parameters and watch the "Simulated Profit Matrix" update in real-time.
