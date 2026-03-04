CREATE TABLE dbo.Customers (
    CustomerID      INT IDENTITY(1,1) PRIMARY KEY,
    Name            NVARCHAR(100) NOT NULL,
    Prefecture      NVARCHAR(50)  NOT NULL,
    CreatedAt       DATETIME2(0)  NOT NULL DEFAULT SYSDATETIME()
);