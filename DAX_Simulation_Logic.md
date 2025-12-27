DAX Logic (Simulation Engine)

### 1. The Core Simulation Algorithm
This DAX measure is the main part of the project. It handles 7 different parameters simultaneously to calculate `Simulated Profit` in real time without performance lag using `SUMX` iterators.

'''dax
Total Profit Simulation = 
VAR FurniturePriceRate = 'Furniture Price Change'[Furniture Priece Change Value]
VAR TechPriceRate = 'Technology Price Change'[Technology Priece Change Value]
VAR OfficePriceRate = 'Office Supplies Price Changes'[Office Supplies Price Changes Value]

VAR FurnitureCostRate = 'Furniture Cost Change'[Furniture Cost Change Value]
VAR TechCostRate = 'Technology Cost Change'[Technology Cost Change Value]
VAR OfficeCostRate = 'Office Supplies Cost Changes'[Office Supplies Cost Changes Value]

VAR ShippingCostRate = 'Shipping Cost Change'[Shipping Cost Change Value]

RETURN
SUMX(
    Orders, 
    
    VAR CurrentSales = Orders[Sales]
    VAR CurrentProfit = Orders[Profit]
    VAR CurrentShipping = Orders[Shipping_Cost]
       
    VAR CurrentCOGS = CurrentSales - CurrentProfit - CurrentShipping
    
    VAR SelectedPriceIncrease = 
        SWITCH(
            Orders[Category],
            "Furniture", FurniturePriceRate,
            "Technology", TechPriceRate,
            "Office Supplies", OfficePriceRate,
            0 
        )
    VAR NewSales = CurrentSales * (1 + SelectedPriceIncrease)

    VAR SelectedCostIncrease = 
        SWITCH(
            Orders[Category],
            "Furniture", FurnitureCostRate,
            "Technology", TechCostRate,
            "Office Supplies", OfficeCostRate,
            0 
        )
    VAR NewCOGS = CurrentCOGS * (1 + SelectedCostIncrease)
    
    VAR NewShipping = CurrentShipping * (1 + ShippingCostRate)
    
    RETURN
    NewSales - (NewCOGS + NewShipping)
)


### 2. Dynamic Inventory Optimization (Pareto/ABC Architecture)
*Uses a "Measure Branching" approach to segment products dynamically based on their revenue contribution. This logic allows for the dynamic re-classification of products (A/B/C) when simulation parameters change.*

'''dax
// 1. Calculate the Grand Total for the denominator (Removes Product Filters)
Pareto Grand Total = CALCULATE([Total Turnover], ALL(Orders[Product_Name]))

// 2. Calculate Cumulative Revenue (The Running Total)
Pareto Cumulative Revenue = 
VAR CurrentRevenue = [Total Turnover]
VAR AllProducts = ALL('Orders'[Product_Name])
RETURN
CALCULATE(
    [Total Turnover],
    FILTER(
        AllProducts,
        [Total Turnover] >= CurrentRevenue
    )
)

// 3. Determine the Cumulative Percentage
Pareto % = DIVIDE([Pareto Cumulative Revenue], [Pareto Grand Total], 0)

// 4. Segmentation Logic (A: Top 80%, B: Next 15%, C: Bottom 5%)
ABC Class = 
VAR Percentage = [Pareto %]
RETURN
SWITCH(
    TRUE(),
    Percentage <= 0.80, "A (Critical - 80%)",
    Percentage <= 0.95, "B (Important - 15%)",
    "C (Standard - 5%)"
)

// 5. Dynamic Counting for Visualization (Overcomes Legend Limitation)
ABC Product Count (Dynamic) = 
VAR SelectedClass = SELECTEDVALUE('ABC Legend Table'[Class Name])
RETURN
COUNTROWS(
    FILTER(
        VALUES(Orders[Product_Name]), -- Iterates through virtual table of products
        [ABC Class] = SelectedClass   -- Checks dynamic class against the visual legend
    )
)
