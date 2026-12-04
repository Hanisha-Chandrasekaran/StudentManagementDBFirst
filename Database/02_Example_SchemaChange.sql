/* =====================================================================
   OPTIONAL demo of the DB First workflow:
   1) change the database here in SQL Server first,
   2) then re-run Scaffold-DbContext with -Force to refresh the C# models.
   ===================================================================== */
USE StudentManagementDBFirstDB;
GO

-- Example change: add a Phone column to Students
-- ALTER TABLE dbo.Students ADD Phone NVARCHAR(20) NULL;
-- GO
-- Then run the Scaffold-DbContext command from README.md (step 3) and the
-- Student class gains:  public string? Phone { get; set; }
