/* PROJECT: Strategic Profitability & Simulation Engine

CREATE VIEW [dbo].[View_Project_Data] AS
SELECT 
    [Order ID],
    [Order Date],
    [Product_Name],
    [Category],     -- (Furniture, Technology, Office Supplies)
    [Sub_Category], -- (Chairs, Phones, Binders etc.)
    [Sales],        -- Ciro
    [Quantity],     -- Adet
    [Profit],       -- Net Kâr

    ([Sales] - [Profit]) AS [Estimated Cost]
FROM 
    [dbo].[Orders]