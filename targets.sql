CREATE DATABASE SalesProject;
GO
USE SalesProject;
GO

CREATE TABLE SalesTargets (
    TargetYear INT,
    Region VARCHAR(20),
    Category VARCHAR(30),
    SalesTarget DECIMAL(12,2)
);

INSERT INTO SalesTargets VALUES (2023, 'West', 'Furniture', 91652.82);
INSERT INTO SalesTargets VALUES (2023, 'West', 'Office Supplies', 111620.38);
INSERT INTO SalesTargets VALUES (2023, 'West', 'Technology', 113320.56);
INSERT INTO SalesTargets VALUES (2023, 'East', 'Furniture', 86876.29);
INSERT INTO SalesTargets VALUES (2023, 'East', 'Office Supplies', 120861.17);
INSERT INTO SalesTargets VALUES (2023, 'East', 'Technology', 107045.16);
INSERT INTO SalesTargets VALUES (2023, 'Central', 'Furniture', 86601.98);
INSERT INTO SalesTargets VALUES (2023, 'Central', 'Office Supplies', 120178.46);
INSERT INTO SalesTargets VALUES (2023, 'Central', 'Technology', 99824.9);
INSERT INTO SalesTargets VALUES (2023, 'South', 'Furniture', 93739.27);
INSERT INTO SalesTargets VALUES (2023, 'South', 'Office Supplies', 109676.53);
INSERT INTO SalesTargets VALUES (2023, 'South', 'Technology', 100995.69);
INSERT INTO SalesTargets VALUES (2024, 'West', 'Furniture', 104793.77);
INSERT INTO SalesTargets VALUES (2024, 'West', 'Office Supplies', 143185.79);
INSERT INTO SalesTargets VALUES (2024, 'West', 'Technology', 113930.48);
INSERT INTO SalesTargets VALUES (2024, 'East', 'Furniture', 100510.53);
INSERT INTO SalesTargets VALUES (2024, 'East', 'Office Supplies', 137825.41);
INSERT INTO SalesTargets VALUES (2024, 'East', 'Technology', 134231.55);
INSERT INTO SalesTargets VALUES (2024, 'Central', 'Furniture', 108040.75);
INSERT INTO SalesTargets VALUES (2024, 'Central', 'Office Supplies', 131622.77);
INSERT INTO SalesTargets VALUES (2024, 'Central', 'Technology', 134934.93);
INSERT INTO SalesTargets VALUES (2024, 'South', 'Furniture', 96751.28);
INSERT INTO SalesTargets VALUES (2024, 'South', 'Office Supplies', 144035.63);
INSERT INTO SalesTargets VALUES (2024, 'South', 'Technology', 118015.97);
INSERT INTO SalesTargets VALUES (2025, 'West', 'Furniture', 109418.65);
INSERT INTO SalesTargets VALUES (2025, 'West', 'Office Supplies', 137425.5);
INSERT INTO SalesTargets VALUES (2025, 'West', 'Technology', 131175.38);
INSERT INTO SalesTargets VALUES (2025, 'East', 'Furniture', 125247.94);
INSERT INTO SalesTargets VALUES (2025, 'East', 'Office Supplies', 139298.42);
INSERT INTO SalesTargets VALUES (2025, 'East', 'Technology', 138626.05);
INSERT INTO SalesTargets VALUES (2025, 'Central', 'Furniture', 121072.8);
INSERT INTO SalesTargets VALUES (2025, 'Central', 'Office Supplies', 145002.55);
INSERT INTO SalesTargets VALUES (2025, 'Central', 'Technology', 137702.47);
INSERT INTO SalesTargets VALUES (2025, 'South', 'Furniture', 107499.31);
INSERT INTO SalesTargets VALUES (2025, 'South', 'Office Supplies', 135693.73);
INSERT INTO SalesTargets VALUES (2025, 'South', 'Technology', 128378.55);
GO
SELECT * FROM SalesTargets;