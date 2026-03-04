CREATE TABLE dbo.Products (
    ProductID       INT IDENTITY(1,1) PRIMARY KEY,
    ProductName     NVARCHAR(100) NOT NULL,
    Category        NVARCHAR(50)  NOT NULL,
    Stock           INT           NOT NULL DEFAULT 0,
    UpdatedAt       DATETIME2(0)  NOT NULL DEFAULT SYSDATETIME()
);