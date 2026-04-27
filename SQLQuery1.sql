CREATE TABLE DimCustomer (
CustomerID INT IDENTITY(1,1) PRIMARY KEY,
CustomerName VARCHAR(100),
Segment VARCHAR(50)
);
CREATE TABLE DimProduct (
ProductID INT IDENTITY(1,1) PRIMARY KEY,
Category VARCHAR(50),
SubCategory VARCHAR(50),
ProductName VARCHAR(150)
);
CREATE TABLE DimLocation (
LocationID INT IDENTITY(1,1) PRIMARY KEY,
Region VARCHAR(50),
State VARCHAR(50),
City VARCHAR(50)
);
CREATE TABLE DimDate (
DateID INT IDENTITY(1,1) PRIMARY KEY,
OrderDate DATE,
Year INT,
Quarter INT,
Month INT,
Day INT
);
CREATE TABLE FactSales (
SalesID INT IDENTITY(1,1) PRIMARY KEY,
CustomerID INT,
ProductID INT,
LocationID INT,
DateID INT,
Sales FLOAT,
Profit FLOAT,
Quantity INT
);