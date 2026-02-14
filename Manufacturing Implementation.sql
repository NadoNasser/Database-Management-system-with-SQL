-- Create the database
--CREATE  DATABASE ManufacturingDB;
GO

USE ManufacturingDB;

CREATE TABLE Workshop (
    Workshop_ID INT PRIMARY KEY,
    Workshop_name NVARchAR(255),
    Unit_code  NVARCHAR (50)
);

-- Tool Asset table
CREATE TABLE Tool_Asset (
    Asset_ID INT PRIMARY KEY,
    Asset_Name VARCHAR(255),
    Description TEXT,
    Purchase_Date DATE,
    Cost FLOAT,
    Status VARCHAR(50),
    Est_Lifespan_Hours INT,
    Workshop_ID INT,
    FOREIGN KEY (Workshop_ID) REFERENCES Workshop (Workshop_ID) ,
);

-- Department table
CREATE TABLE Department (
    Department_ID INT PRIMARY KEY,
    Department_Name VARCHAR(255),
    );


-- Product Category table
CREATE TABLE Product_Category (
    Category_ID INT PRIMARY KEY,
    Category_Name VARCHAR(255),
    );
-- Employee table
CREATE TABLE Employee (
    Employee_ID INT PRIMARY KEY,
    Name VARCHAR(255),
    Job_Title VARCHAR(255),
    Salary FLOAT,
    Department_ID INT,
    Workshop_ID INT,
    Supervisor_ID INT,
    FOREIGN KEY (Department_ID) REFERENCES Department(Department_ID),
    FOREIGN KEY (Supervisor_ID) REFERENCES Employee(Employee_ID),
    FOREIGN KEY (Workshop_ID) REFERENCES Workshop(Workshop_ID)
);
 
        -- Specialization table
CREATE TABLE Specialization (
    Spec_ID INT PRIMARY KEY,
    Spec_Name VARCHAR(255),
    workshop_ID INT
    FOREIGN KEY (Workshop_ID) REFERENCES Workshop(Workshop_ID)
);

-- Storage Unit table
CREATE TABLE Storage_Unit (
    Storage_ID INT PRIMARY KEY,
    Name VARCHAR(255),
    Location VARCHAR(255)
);

-- Raw Material table
CREATE TABLE Raw_Material (
    Material_ID INT PRIMARY KEY,
    Material_Name VARCHAR(255),
    Unit_of_Measure VARCHAR(50),
    Stock_Level FLOAT,
    Is_Reusable_Flag BIT
);

-- Storage Material (junction table)
CREATE TABLE Storage_Material (
    Storage_ID INT,
    Material_ID INT,
    PRIMARY KEY (Storage_ID, Material_ID),
    FOREIGN KEY (Storage_ID) REFERENCES Storage_Unit(Storage_ID),
    FOREIGN KEY (Material_ID) REFERENCES Raw_Material(Material_ID)
);

-- Product table
CREATE TABLE Product (
    Product_ID INT PRIMARY KEY,
    Product_Name VARCHAR(255),
    Technical_Specs TEXT,
    Category_ID INT,
    Depth FLOAT,
    Width FLOAT,
    Height FLOAT,
    FOREIGN KEY (Category_ID) REFERENCES Product_Category(Category_ID)
);

-- Work Order table
CREATE TABLE Work_Order (
    Work_Order_ID INT PRIMARY KEY,
    Product_ID INT,
    Start_Time DATETIME,
    End_Time DATETIME,
    Actual_Waste FLOAT,
    Batch_Size INT,
    Department_ID INT,
    Instruction_Type VARCHAR(50),
    FOREIGN KEY (Product_ID) REFERENCES Product(Product_ID),
    FOREIGN KEY (Department_id) REFERENCES Department(Department_ID)
);


CREATE TABLE Route (
    Route_ID INT PRIMARY KEY,
    Route_name NVARchAR(255),
    Start_location NVARCHAR(255),
    End_location NVARCHAR(255),
    Distance FLOAT,
    Estimated_Duration FLOAT,
    Status nvarchar(50)
);


-- Supplier table
CREATE TABLE Supplier (
    Supplier_ID INT PRIMARY KEY,
    Supplier_Name VARCHAR(255),
    Phone VARCHAR(50),
    Email VARCHAR(255),
    Location VARCHAR(255),
    route_id INT,
    Amount DECIMAL(10, 2),
    Payment_Type VARCHAR(50),
    Notes TEXT
    FOREIGN KEY (route_id) REFERENCES route(route_id)
);

-- Supplier-Material relationship table
CREATE TABLE Supplier_Material (
    Supplier_ID INT,
    Material_ID INT,
    Quantity INT,
    PRIMARY KEY (Supplier_ID, Material_ID),
    FOREIGN KEY (Supplier_ID) REFERENCES Supplier(Supplier_ID),
    FOREIGN KEY (Material_ID) REFERENCES Raw_Material(Material_ID)
);

CREATE TABLE Orders (
    Order_ID INT PRIMARY KEY,
    Order_Name NVARCHAR(50),
    Total_Type NVARCHAR(50),
    fulfillment_status NVARCHAR(50),
    Client_id INT,
    Supplier_ID INT,
    route_ID INT,
    FOREIGN KEY (route_id) REFERENCES Route(route_id),
    FOREIGN KEY (Supplier_id) REFERENCES Supplier(supplier_ID)
);

CREATE TABLE Truck (
    Truck_plate_num INT ,
    Capacity INT,
    Owner  NVARCHAR(50),
    Route_id INT,
    primary key (Truck_plate_num),
    FOREIGN KEY (Route_id) REFERENCES Route(Route_id)
);

-- Delivery table
CREATE TABLE Delivery (
    Delivery_ID INT PRIMARY KEY,
    Order_ID INT,
    Truck_Plate_Num INT,
    Capacity FLOAT,
    driver_name VARCHAR(255),
    route_id INT,
    delivary_date DATE,
    delivery_confirm BIT,
    Departure_timestamp DATETIME,
    FOREIGN KEY (Order_ID) REFERENCES Orders(Order_ID),
    FOREIGN KEY (Truck_Plate_Num) REFERENCES Truck(Truck_Plate_Num),
    FOREIGN KEY (route_id) REFERENCES Route(route_id)

);

-- Installation Plan table
CREATE TABLE Installment_Plan (
    Plan_ID INT PRIMARY KEY,
    Order_ID INT,
    Total_Amount DECIMAL(10, 2),
    Number_of_Installments INT,
    Installment_Amount DECIMAL(10, 2),
    Start_Date DATETIME,
    End_Date DATETIME
);

CREATE TABLE Maintenance (
    Log_ID INT PRIMARY KEY,
    Assit_id INT,
    Employee_ID INT,
    Maintenance_date DATETIME,
    Maintenance_type NVARCHAR(50),
    Descryption  TEXT,
    Cost FLOAT,
    resolution_Status nvarchar(50)
);

CREATE TABLE Employee_worksorder (
    Employee_ID INT ,
    Work_Order_id INT
    primary key (employee_id,Work_Order_id),
    FOREIGN KEY (employee_id) REFERENCES employee(employee_id),
    FOREIGN KEY (Work_Order_id) REFERENCES work_order(Work_Order_id)
);

CREATE TABLE WorkOrder_material (
    Work_Order_ID INT ,
    Material_id INT,
    Quantity  INT,
    primary key (Material_id,Work_Order_id),
    FOREIGN KEY (Material_id) REFERENCES Raw_Material(Material_id),
    FOREIGN KEY (Work_Order_id) REFERENCES work_order(Work_Order_id)
);


CREATE TABLE Feedback (
    Feedback_id INT ,
    Order_id INT,
    Descriotion  NVARCHAR(max),
    Route_id INT,
    primary key (Feedback_id),
    FOREIGN KEY (Order_id) REFERENCES Orders (Order_id)
    );

CREATE TABLE Serial_item (
    Serial_num INT ,
    Product_id INT,
    Work_Order_Id  INT,
    Current_state NVARCHAR(50),
    primary key (Serial_num),
    FOREIGN KEY (Product_id) REFERENCES Product (Product_id),
    FOREIGN KEY (Work_Order_Id) REFERENCES Work_order (Work_Order_Id)
    );

    CREATE TABLE Client (
    client_id INT ,
    client_name nvarchar(200),
    phone CHAR(10) ,--SUITABLE FOR ALL COUNTRY NUMBERS,LESS STORAGE
    Email NVARCHAR(20),
    Route_id INT,
    primary key (Client_id),
    FOREIGN KEY (Route_id) REFERENCES Route (Route_id)
    );

    CREATE TABLE Order_product (
    Order_id INT ,
    Product_id INT,
    Quantity INT ,
    primary key (Order_id,Product_id),
    FOREIGN KEY (Order_id) REFERENCES Orders (Order_id),
    FOREIGN KEY (product_id) REFERENCES product (Product_id)
    );



--Create different schemas for database
GO
Create schema production;
GO
CREATE SCHEMA inventory;
GO
Create schEmA hr;
GO
CREATE SCHEMA sales;
GO
CREATE SCHEMA finance;
GO
CREATE SCHEMA supply;
GO
CREATE SCHEMA logistics ;
GO

--CHANGE TABLES SCHEMA
--1 PRODUCTION SCHEMA
ALTER SCHEMA production TRANSFER dbo.work_order;
ALTER SCHEMA production TRANSFER dbo.workorder_material
ALTER SCHEMA  production TRANSFER dbo.Product
ALTER SCHEMA production TRANSFER dbo.product_category
ALTER SCHEMA production TRANSFER dbo.serial_item

--2 INVENTORY SCHEMA
ALTER SCHEMA inventory TRANSFER dbo.raw_material;
ALTER SCHEMA inventory TRANSFER dbo.storage_unit
ALTER SCHEMA  inventory TRANSFER dbo.storage_material
ALTER SCHEMA inventory TRANSFER dbo.tool_asset
ALTER SCHEMA inventory TRANSFER dbo.maintenance

--3 HR schema
ALTER SCHEMA HR TRANSFER dbo.EMPLOYEE;
ALTER SCHEMA HR TRANSFER dbo.DEPARTMENT
ALTER SCHEMA HR TRANSFER dbo.sPECIALIZATION
ALTER SCHEMA HR TRANSFER dbo.EMPLOYEE_WORKSORDER
ALTER SCHEMA HR TRANSFER dbo.workshop

--4 sales schema
ALTER SCHEMA SALES TRANSFER dbo.Orders;
ALTER SCHEMA SALES TRANSFER dbo.Order_Product
ALTER SCHEMA SALES TRANSFER dbo.Client
ALTER SCHEMA SALES TRANSFER dbo.Feedback

--5 finance schema
ALTER SCHEMA finance TRANSFER dbo.Payment;
ALTER SCHEMA finance TRANSFER dbo.Installment_Plan;

--6 supply Schema
ALTER SCHEMA finance TRANSFER dbo.Payment;
ALTER SCHEMA finance TRANSFER dbo.Installment_Plan
--7 supply Schema
ALTER SCHEMA Supply TRANSFER dbo.Supplier_Material;
ALTER SCHEMA supply TRANSFER dbo.Supplier
--8 logistics Schema
ALTER SCHEMA logistics TRANSFER dbo.Delivery;
ALTER SCHEMA logistics TRANSFER dbo.Truck
ALTER SCHEMA logistics TRANSFER dbo.route

--constrains
ALTER TABLE sales.Client
ADD CONSTRAINT CK_Client_Phone
CHECK (
    Phone LIKE '1[0-8][0-8][0-8][0-8][0-8][0-8][0-8][0-8][0-8]'
);
--indexing
--1 APPLY INDEX ON PHONE NUMBER
CREATE UNIQUE NONCLUSTERED INDEX PHONE_NUM
ON sales.Client(phone);
--2 APPLY INDEX ON WORKSHOP ID
CREATE NONCLUSTERED INDEX DEP_BASE
ON [hr].[Employee](DEPARTMENT_ID);
--3 APPLY INDEX BASED IN SPECIFIC MACHINE AND MAINTANENCE DATE
CREATE NONCLUSTERED INDEX MAIN_ASS_DATE
ON inventory.Maintenance(assit_id,maintenance_date)
--4 APPLY INDEX ON ROUDE ID PER EACH CLIENT
CREATE NONCLUSTERED INDEX CLIENTROUTE
ON [sales].[Client](ROUTE_ID)
--5 APPLY INDEX ON ROUDE ID PER EACH SUPPLIER
CREATE NONCLUSTERED INDEX SUPLIERROUTE
ON [supply].[Supplier](ROUTE_ID)


--ADVANCED QUERIES
--1: Complete Production Cost Analysis
WITH MaterialCosts AS (
    SELECT wo.Work_Order_ID,
           wo.Product_ID,
          SUM(wom.Quantity * rm.Unit_of_Measure) AS Total_Material_Cost
    FROM Work_Order wo
    JOIN Work_Order_Material wom ON wo.Work_Order_ID = wom.Work_Order_ID
    JOIN Raw_Material rm ON wom.Material_ID = rm.Material_ID
    GROUP BY wo.Work_Order_ID, wo.Product_ID
),
LaborCosts AS (
    SELECT 
        wo.Work_Order_ID,
        COUNT(DISTINCT ew.Employee_ID) AS Employees_Assigned,
        AVG(e.Salary) / 160 * 
        DATEDIFF(HOUR, wo.Start_Time, COALESCE(wo.End_Time, GETDATE())) AS Labor_Cost
    FROM Work_Order wo
    JOIN Employee_WorkOrder ew ON wo.Work_Order_ID = ew.Work_Order_ID
    JOIN Employee e ON ew.Employee_ID = e.Employee_ID
    WHERE wo.Start_Time IS NOT NULL
    GROUP BY wo.Work_Order_ID, wo.Start_Time, wo.End_Time
),
ProductionSummary AS (
    SELECT 
        p.Product_ID,
        p.Product_Name,
        COUNT(DISTINCT wo.Work_Order_ID) AS Total_Work_Orders,
        SUM(wo.Quantity) AS Total_Units_Produced,
        AVG(COALESCE(mc.Total_Material_Cost, 0)) AS Avg_Material_Cost_Per_Order,
        AVG(COALESCE(lc.Labor_Cost, 0)) AS Avg_Labor_Cost_Per_Order
    FROM Product p
    LEFT JOIN Work_Order wo ON p.Product_ID = wo.Product_ID
    LEFT JOIN MaterialCosts mc ON wo.Work_Order_ID = mc.Work_Order_ID
    LEFT JOIN LaborCosts lc ON wo.Work_Order_ID = lc.Work_Order_ID
    GROUP BY p.Product_ID, p.Product_Name
)
SELECT 
    Product_ID,
    Product_Name,
    Total_Work_Orders,
    Total_Units_Produced,
    ROUND(Avg_Material_Cost_Per_Order, 2) AS Avg_Material_Cost,
    ROUND(Avg_Labor_Cost_Per_Order, 2) AS Avg_Labor_Cost,
    ROUND(Avg_Material_Cost_Per_Order + Avg_Labor_Cost_Per_Order, 2) AS Total_Avg_Cost_Per_Order,
    ROUND((Avg_Material_Cost_Per_Order + Avg_Labor_Cost_Per_Order) / 
          NULLIF(Total_Units_Produced / NULLIF(Total_Work_Orders, 0), 0), 2) AS Cost_Per_Unit
FROM ProductionSummary
WHERE Total_Work_Orders > 0
ORDER BY Total_Avg_Cost_Per_Order DESC;



--2 Employee Performance Ranking with Percentile
ProductivityRanking AS (
    SELECT *,PERCENT_RANK() OVER (ORDER BY Units_Per_Hour DESC) AS Productivity_Percentile,
        NTILE(10) OVER (ORDER BY Units_Per_Hour DESC) AS Performance_Decile,
        ROW_NUMBER() OVER (PARTITION BY Department_Name ORDER BY Units_Per_Hour DESC) AS Dept_Rank,
        AVG(Units_Per_Hour) OVER (PARTITION BY Department_Name) AS Dept_Avg_Productivity,
        AVG(Units_Per_Hour) OVER () AS Company_Avg_Productivity
    FROM EmployeeProductivity
    WHERE Work_Orders_Completed > 0
)
SELECT 
    Employee_ID,
    Name,
    Job_Title,
    Department_Name,
    Salary,
    Work_Orders_Completed,
    Total_Units_Produced,
    Total_Hours_Worked,
    Units_Per_Hour AS Productivity_Rate,
    ROUND(Company_Avg_Productivity, 2) AS Company_Avg,
    ROUND(Dept_Avg_Productivity, 2) AS Dept_Avg,
    ROUND((Units_Per_Hour - Dept_Avg_Productivity) / NULLIF(Dept_Avg_Productivity, 0) * 100, 2) AS Variance_From_Dept_Avg_Pct,
    Dept_Rank,
    Performance_Decile,
    ROUND(Productivity_Percentile * 100, 2) AS Percentile_Rank,
    CASE 
        WHEN Performance_Decile <= 2 THEN 'Top Performer'
        WHEN Performance_Decile <= 5 THEN 'Above Average'
        WHEN Performance_Decile <= 8 THEN 'Average'
        ELSE 'Needs Improvement'
    END AS Performance_Category,
    CASE 
        WHEN Performance_Decile <= 2 THEN 'Bonus Eligible'
        WHEN Performance_Decile >= 9 THEN 'Training Recommended'
        ELSE 'Standard'
    END AS HR_Action
FROM ProductivityRanking
ORDER BY Units_Per_Hour DESC;
--STORED PROCEDURES
-- 1 STORED PROCEDURES TO PROCESS New Order with Full Validation
CREATE PROCEDURE sp_ProcessNewOrder
    @ClientID INT,
    @ProductID INT,
    @Quantity INT,
    @OrderType VARCHAR(50) = 'Standard',
    @RouteID INT = NULL,
    @OrderID INT OUTPUT,
    @StatusMessage VARCHAR(500) OUTPUT
AS
BEGIN
    BEGIN TRY
        BEGIN TRANSACTION;
        -- Validation 1: Check if client exists and is active
        IF NOT EXISTS (SELECT 1 FROM Client WHERE Client_ID = @ClientID)
        BEGIN
            SET @StatusMessage = 'Error: Client does not exist';
            ROLLBACK TRANSACTION;
            RETURN -1;
        END
        
        -- Validation 2: Check if product exists
        IF NOT EXISTS (SELECT 1 FROM Product WHERE Product_ID = @ProductID)
        BEGIN
            SET @StatusMessage = 'Error: Product does not exist';
            ROLLBACK TRANSACTION;
            RETURN -2;
        END
        
        -- Validation 3: Check material availability
        DECLARE @MaterialShortage INT = 0;
        
        SELECT @MaterialShortage = COUNT(*)
        FROM Work_Order_Material wom
        JOIN Raw_Material rm ON wom.Material_ID = rm.Material_ID
        WHERE wom.Work_Order_ID IN (
            SELECT Work_Order_ID 
            FROM Work_Order 
            WHERE Product_ID = @ProductID)
        AND rm.Stock_Level < (wom.Quantity * @Quantity);
        
        IF @MaterialShortage > 0
        BEGIN
            SET @StatusMessage = 'Warning: Insufficient materials for ' + 
                               CAST(@MaterialShortage AS VARCHAR) + ' components';
        END
        
        -- Create the order
        INSERT INTO Orders (Client_ID, Order_Date, Order_Type, Current_Status)
        VALUES (@ClientID, GETDATE(), @OrderType, 'Pending');
        
        SET @OrderID = SCOPE_IDENTITY();
        
        -- Add product to order
        INSERT INTO Order_Product (Order_ID, Product_ID, Quantity)
        VALUES (@OrderID, @ProductID, @Quantity);
        
        -- Create work order
        DECLARE @WorkOrderID INT;
        INSERT INTO Work_Order (Product_ID, Department_ID, Start_Time, Quantity, Batch_Size)
        VALUES (@ProductID, 1, NULL, @Quantity, @Quantity);
        
        SET @WorkOrderID = SCOPE_IDENTITY();
        
        -- Reserve materials
        INSERT INTO Work_Order_Material (Work_Order_ID, Material_ID, Quantity)
        SELECT @WorkOrderID, rm.Material_ID, (@Quantity * 1.0) -- Adjust multiplier as needed
        FROM Raw_Material rm
        WHERE rm.Material_ID IN (
            SELECT DISTINCT Material_ID 
            FROM Supplier_Material 
            WHERE Material_ID IS NOT NULL);
        
        -- Create delivery record if route specified
        IF @RouteID IS NOT NULL
        BEGIN
            INSERT INTO Delivery (Order_ID, route_id, Departure_Timestamp)
            VALUES (@OrderID, @RouteID, NULL);
        END
        
        COMMIT TRANSACTION;
        
        IF @StatusMessage IS NULL OR @StatusMessage = ''
            SET @StatusMessage = 'Success: Order ' + CAST(@OrderID AS VARCHAR) + 
                               ' created successfully';
        
        RETURN 0;
        
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;
            
        SET @StatusMessage = 'Error: ' + ERROR_MESSAGE();
        RETURN -99;
    END CATCH
END;
GO


--2.SP OF Automated Inventory Reorder System 
CREATE PROCEDURE sp_AutoReorderMaterials
    @ReorderThreshold FLOAT = 20.0,
    @MaxOrderValue DECIMAL(18,2) = 50000.00,
    @DryRun BIT = 0  -- 1 = preview only, 0 = execute
AS
BEGIN
    -- Temporary table for reorder recommendations
    CREATE TABLE #ReorderRecommendations (
        Material_ID INT,
        Material_Name VARCHAR(255),
        Current_Stock FLOAT,
        Recommended_Order_Qty INT,
        Estimated_Cost DECIMAL(18,2),
        Supplier_ID INT,
        Supplier_Name VARCHAR(255),
        Priority_Level VARCHAR(20),
        Days_Until_Stockout INT
    );
    
    -- Calculate daily consumption rate and project stockout
    WITH MaterialConsumption AS (
        SELECT 
            rm.Material_ID,
            rm.Material_Name,
            rm.Stock_Level,
            rm.Is_Reusable_Flag,
            AVG(wom.Quantity) AS Avg_Daily_Usage,
            COUNT(DISTINCT wo.Work_Order_ID) AS Usage_Frequency
        FROM Raw_Material rm
        LEFT JOIN Work_Order_Material wom ON rm.Material_ID = wom.Material_ID
        LEFT JOIN Work_Order wo ON wom.Work_Order_ID = wo.Work_Order_ID
        WHERE wo.Start_Time >= DATEADD(DAY, -30, GETDATE())
        GROUP BY rm.Material_ID, rm.Material_Name, rm.Stock_Level, rm.Is_Reusable_Flag
    )
    INSERT INTO #ReorderRecommendations
    SELECT 
        mc.Material_ID,
        mc.Material_Name,
        mc.Stock_Level,
        CASE 
            WHEN mc.Avg_Daily_Usage > 0 THEN
                CEILING((100 - mc.Stock_Level) / 10) * 10  -- Round up to nearest 10
            ELSE 50  -- Default order quantity
        END AS Recommended_Order_Qty,
        CASE 
            WHEN mc.Avg_Daily_Usage > 0 THEN
                CEILING((100 - mc.Stock_Level) / 10) * 10 * ISNULL(sm.quantity, 10)
            ELSE 50 * ISNULL(sm.quantity, 10)
        END AS Estimated_Cost,
        sm.Supplier_ID,
        s.Supplier_Name,
        CASE 
            WHEN mc.Stock_Level < 10 THEN 'CRITICAL'
            WHEN mc.Stock_Level < @ReorderThreshold THEN 'HIGH'
            WHEN mc.Stock_Level < @ReorderThreshold * 1.5 THEN 'MEDIUM'
            ELSE 'LOW'
        END AS Priority_Level,
        CASE 
            WHEN mc.Avg_Daily_Usage > 0 THEN
                FLOOR(mc.Stock_Level / NULLIF(mc.Avg_Daily_Usage, 0))
            ELSE 999
        END AS Days_Until_Stockout
    FROM MaterialConsumption mc
    LEFT JOIN Supplier_Material sm ON mc.Material_ID = sm.Material_ID
    LEFT JOIN Supplier s ON sm.Supplier_ID = s.Supplier_ID
    WHERE mc.Stock_Level < @ReorderThreshold
        AND mc.Is_Reusable_Flag = 1;
    
    -- Show recommendations
    SELECT 
        Material_ID,
        Material_Name,
        Current_Stock,
        Recommended_Order_Qty,
        Estimated_Cost,
        Supplier_Name,
        Priority_Level,
        Days_Until_Stockout,
        CASE 
            WHEN Days_Until_Stockout <= 3 THEN 'URGENT - Order Immediately'
            WHEN Days_Until_Stockout <= 7 THEN 'HIGH - Order This Week'
            WHEN Days_Until_Stockout <= 14 THEN 'MEDIUM - Order Soon'
            ELSE 'LOW - Monitor'
        END AS Action_Required
    FROM #ReorderRecommendations
    ORDER BY 
        CASE Priority_Level
            WHEN 'CRITICAL' THEN 1
            WHEN 'HIGH' THEN 2
            WHEN 'MEDIUM' THEN 3
            ELSE 4
        END,
        Days_Until_Stockout;
    
    -- If not a dry run, create purchase orders
    IF @DryRun = 0
    BEGIN
        DECLARE @MaterialID INT, @SupplierID INT, @OrderQty INT, @Cost DECIMAL(18,2);
        DECLARE @TotalCost DECIMAL(18,2) = 0;
        
        DECLARE reorder_cursor CURSOR FOR
        SELECT Material_ID, Supplier_ID, Recommended_Order_Qty, Estimated_Cost
        FROM #ReorderRecommendations
        WHERE Priority_Level IN ('CRITICAL', 'HIGH')
            AND Supplier_ID IS NOT NULL
        ORDER BY Priority_Level, Days_Until_Stockout;
        
        OPEN reorder_cursor;
        FETCH NEXT FROM reorder_cursor INTO @MaterialID, @SupplierID, @OrderQty, @Cost;
        
        WHILE @@FETCH_STATUS = 0 AND @TotalCost + @Cost <= @MaxOrderValue
        BEGIN
            -- Insert purchase order (would need a PurchaseOrder table in real implementation)
            PRINT 'Creating purchase order for Material ' + CAST(@MaterialID AS VARCHAR) + 
                  ' - Quantity: ' + CAST(@OrderQty AS VARCHAR) + 
                  ' - Cost: $' + CAST(@Cost AS VARCHAR);
            
            SET @TotalCost = @TotalCost + @Cost;
            
            FETCH NEXT FROM reorder_cursor INTO @MaterialID, @SupplierID, @OrderQty, @Cost;
        END
        
        CLOSE reorder_cursor;
        DEALLOCATE reorder_cursor;
        
        SELECT 
            COUNT(*) AS Orders_Created,
            @TotalCost AS Total_Order_Value,
            @MaxOrderValue - @TotalCost AS Remaining_Budget
    END
    
    DROP TABLE #ReorderRecommendations;
END;
GO


--TRIGGERS
--1.AUDIT TRAIL FOR ORDERS
CREATE TABLE Order_Audit (
    Audit_ID INT IDENTITY(1,1) PRIMARY KEY,
    Order_ID INT,
    Action_Type VARCHAR(20),  -- INSERT, UPDATE, DELETE
    Old_Status VARCHAR(50),
    New_Status VARCHAR(50),
    Changed_By VARCHAR(100),
    Changed_Date DATETIME DEFAULT GETDATE(),
    Change_Details VARCHAR(MAX)
);
GO

-- Trigger for INSERT
CREATE TRIGGER trg_Order_Insert_Audit
ON Orders
AFTER INSERT
AS
BEGIN
    INSERT INTO Order_Audit (Order_ID, Action_Type, New_Status, Changed_By, Change_Details)
    SELECT 
        i.Order_ID,
        'INSERT',
        i.Current_Status,
        SYSTEM_USER,
        'New order created for Client ID: ' + CAST(i.Client_ID AS VARCHAR) + 
        ', Order Type: ' + i.Order_Type
    FROM inserted i;
END;
GO
-- Trigger for UPDATE
CREATE TRIGGER trg_Order_Update_Audit
ON Orders
AFTER UPDATE
AS
BEGIN
    INSERT INTO Order_Audit (Order_ID, Action_Type, Old_Status, New_Status, Changed_By, Change_Details)
    SELECT 
        i.Order_ID,
        'UPDATE',
        d.Current_Status,
        i.Current_Status,
        SYSTEM_USER,
        CASE 
            WHEN d.Current_Status <> i.Current_Status 
            THEN 'Status changed from ' + d.Current_Status + ' to ' + i.Current_Status
            ELSE 'Order details updated'
        END
    FROM inserted i
    JOIN deleted d ON i.Order_ID = d.Order_ID;
END;
GO

-- Trigger for DELETE
CREATE TRIGGER trg_Order_Delete_Audit
ON Orders
AFTER DELETE
AS
BEGIN
    INSERT INTO Order_Audit (Order_ID, Action_Type, Old_Status, Changed_By, Change_Details)
    SELECT 
        d.Order_ID,
        'DELETE',
        d.Current_Status,
        NULL,
        SYSTEM_USER,
        'Order deleted - Previous status: ' + d.Current_Status
    FROM deleted d;
END;
GO
--2 AUTOMATIC ORDER STATUS UPDATE TRIGGER
CREATE TRIGGER trg_AutoUpdateOrderStatus
ON Delivery
AFTER INSERT, UPDATE
AS
BEGIN
    -- When delivery is confirmed, update order status to Completed
    UPDATE o
    SET o.Current_Status = 'Completed'
    FROM Orders o
    JOIN inserted i ON o.Order_ID = i.Order_ID
    WHERE i.Delivery_Confirmation = 'Confirmed'
        AND o.Current_Status <> 'Completed';
    
    -- When delivery is scheduled, update order status to In Transit
    UPDATE o
    SET o.Current_Status = 'In Transit'
    FROM Orders o
    JOIN inserted i ON o.Order_ID = i.Order_ID
    WHERE i.Departure_Timestamp IS NOT NULL
        AND i.Delivery_Confirmation IS NULL
        AND o.Current_Status = 'Processing';
END;
GO