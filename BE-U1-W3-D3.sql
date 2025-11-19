--1 
SELECT * FROM [Order Details];
SELECT SUM(Quantity) AS TotaleOrdini FROM [Order Details];
--2
SELECT * FROM Customers;
SELECT COUNT(CompanyName) AS TotaleClienti FROM Customers;
--3
SELECT * FROM Customers;
SELECT COUNT(City) AS LondonCustomers FROM Customers WHERE City = 'London';
--4
SELECT * FROM Orders;
SELECT AVG (Freight) AS TransportAverageCount FROM Orders;
--5
SELECT * FROM Orders;
SELECT AVG (Freight) AS TransportBottm FROM Orders WHERE CustomerID = 'BOTTM';
--6
SELECT * FROM Orders;
SELECT CustomerID,SUM(Freight) AS CustomerdIDTransport FROM Orders GROUP BY CustomerID;
--7
SELECT * FROM Customers;
SELECT City,COUNT(ContactName) AS CustomerCity FROM Customers GROUP BY City;
--8
SELECT * FROM [Order Details];
SELECT OrderID, SUM(UnitPrice * Quantity) AS QuantityPrice FROM [Order Details] GROUP BY OrderID;
--9
SELECT * FROM [Order Details];
SELECT SUM(UnitPrice * Quantity) AS QuantityPrice FROM [Order Details]  WHERE OrderID = 10248;
--10
SELECT categories.CategoryName, COUNT(products.ProductID) AS Products FROM Products products
JOIN Categories categories ON categories.CategoryID = products.CategoryID GROUP BY categories.CategoryName;
--11
SELECT SUM(OrderID), ShipCountry FROM Orders
GROUP BY ShipCountry;
--12
SELECT ShipCountry, AVG(Freight) AS AverageShipingFees FROM Orders
GROUP BY ShipCountry;

