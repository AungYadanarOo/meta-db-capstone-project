USE LittleLemonDB;

-- Task 1: Virtual table for orders with more than two items.
CREATE OR REPLACE VIEW OrdersView AS
SELECT OrderID, Quantity, TotalCost
FROM Orders
WHERE Quantity > 2;

SELECT * FROM OrdersView;

-- Task 2: Orders over $150 with customer and menu details.
SELECT
    Customers.CustomerID,
    Customers.FullName,
    Orders.OrderID,
    Orders.TotalCost,
    Menus.MenuName,
    COALESCE(
        MenuItems.CourseName,
        MenuItems.StarterName,
        MenuItems.DesertName,
        MenuItems.DrinkName
    ) AS ItemName,
    MenuItems.Category
FROM Customers
INNER JOIN Orders
    ON Customers.CustomerID = Orders.CustomerID
INNER JOIN Menus
    ON Orders.MenuID = Menus.MenuID
INNER JOIN MenuItems
    ON Menus.MenuItemsID = MenuItems.MenuItemsID
WHERE Orders.TotalCost > 150
ORDER BY Orders.TotalCost ASC;

-- Task 3: Menu names associated with orders of quantity greater than two.
SELECT MenuName
FROM Menus
WHERE MenuID = ANY (
    SELECT MenuID
    FROM Orders
    WHERE Quantity > 2
);
