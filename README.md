# Student Management System – Assignment 3
**ASP.NET Core Web API + Entity Framework Core (DB First) + SQL Server + React**

Tools: Visual Studio 2022, .NET 9, SQL Server + SSMS, Node.js 18+, Git + GitHub, Google Chrome.

## Solution structure
| Project | Purpose |
|---|---|
| `Database/` | SQL scripts – the database is created **first** (source of truth) |
| `StudentManagementDBFirst.API` | Web API, EF Core DB First (scaffolded models + DbContext), JWT auth |
| `StudentManagementDBFirst.Tests` | **xUnit + Moq** backend unit tests |
| `StudentManagementDBFirst.UI` | **React** (Vite) frontend + **Jest / React Testing Library** tests, plus an ASP.NET static host for IIS Express |

Roles: **Student = read only**, **Teacher = full CRUD** (API: `[Authorize(Roles = "Teacher")]`; UI: controls hidden).
Passwords are stored hashed.

## 1. One-time setup

### 1.1 Create the database FIRST (DB First)
1. Open SSMS and connect to your SQL Server.
2. Open `Database/01_CreateDatabase.sql` and click **Execute**.
   This creates `StudentManagementDBFirstDB` with the `Accounts` and `Students` tables, constraints and 3 sample students.

### 1.2 Connection string
Edit `StudentManagementDBFirst.API/appsettings.json` -> `ConnectionStrings:DefaultConnection`
(default server is `PSILENL153`; change it to your SQL Server name).

### 1.3 JWT secret (User Secrets – never commit the key)
```powershell
cd StudentManagementDBFirst.API
dotnet user-secrets init
dotnet user-secrets set "Jwt:Key" "YOUR-UNIQUE-SECRET-KEY-AT-LEAST-32-CHARACTERS"
```

### 1.4 Scaffold the models from the database (Scaffold-DbContext)
The scaffolded files are already included, so this step is only needed to **demonstrate / refresh** DB First.
Open **Tools > NuGet Package Manager > Package Manager Console**, set **Default project** and
**Startup project** to `StudentManagementDBFirst.API`, then run (edit the server name if needed):
```powershell
Scaffold-DbContext "Server=PSILENL153;Database=StudentManagementDBFirstDB;Trusted_Connection=True;TrustServerCertificate=True;" Microsoft.EntityFrameworkCore.SqlServer -OutputDir Models -ContextDir Data -Context AppDbContext -DataAnnotations -NoOnConfiguring -Force
```
This reverse-engineers the database into `Models/Account.cs`, `Models/Student.cs` and `Data/AppDbContext.cs`.
(`-Force` overwrites existing files; `-NoOnConfiguring` keeps the connection string out of the code –
it comes from `appsettings.json`.)

**Changing the database later (the DB First workflow):**
1. Change the table in SQL Server first (see `Database/02_Example_SchemaChange.sql`).
2. Re-run the `Scaffold-DbContext ... -Force` command above to refresh the C# classes.
3. Extra validation lives in `Metadata/StudentMetadata.cs` (partial class + `[ModelMetadataType]`),
   so it is **not lost** when the models are re-scaffolded.

### 1.5 Install frontend packages
```powershell
cd StudentManagementDBFirst.UI
npm install
```

## 2. Run the application
1. **API:** in Visual Studio set `StudentManagementDBFirst.API` as Startup Project, choose the **https** profile,
   press **F5** -> `https://localhost:7414`. (Trust the dev certificate if asked.)
2. **React UI:** open a new terminal in `StudentManagementDBFirst.UI` and run `npm run dev`
   -> open **http://localhost:5174**.
3. Register a **Teacher** and a **Student**, log in with each and compare the dashboards.

## 3. Run the tests

### 3.1 Backend unit tests (xUnit + Moq)
```powershell
dotnet test StudentManagementDBFirst.Tests
```
(or Visual Studio: Test > Run All Tests). About 53 test cases: CRUD with valid input, null/invalid values,
exception handling (`DbUpdateException`, generic exceptions), role-based access (Student denied / Teacher allowed
for Create-Update-Delete), JWT + password services and the EF repository (in-memory provider).
Controllers are tested with the **repository layer mocked by Moq**, so no database is touched.

### 3.2 Frontend unit tests (Jest + React Testing Library)
```powershell
cd StudentManagementDBFirst.UI
npm test
```
38 tests: successful API responses, error responses and role-based UI visibility (Student vs Teacher).
API calls are mocked with Jest mocks.

Best practice: run the unit tests before deployment, and again (regression testing) after every code change.

## 4. Deployment on IIS Express (local)
1. **API:** select the **IIS Express** profile of `StudentManagementDBFirst.API` and run it
   (`http://localhost:55780`, https `44436`).
2. **UI:** build the React app (output goes to `StudentManagementDBFirst.UI/wwwroot`):
   ```powershell
   cd StudentManagementDBFirst.UI
   npm run build
   ```
   then run `StudentManagementDBFirst.UI` with the **IIS Express** profile (`http://localhost:55790`).
3. If the API is on a different URL (e.g. IIS Express https `44436`), update `API_BASE_URL` in
   `StudentManagementDBFirst.UI/src/config.js` to `https://localhost:44436/api` and run `npm run build` again.

## 5. Git + GitHub
```powershell
git init
git add .
git commit -m "Assignment 3: EF Core DB First + React"
git branch -M main
git remote add origin <your-repo-url>
git push -u origin main
```

## Troubleshooting
- **"Jwt:Key is not configured"** -> run the `dotnet user-secrets set` command (1.3).
- **"Cannot open database" / "Invalid object name"** -> run `Database/01_CreateDatabase.sql` in SSMS (1.1)
  and check the server name in `appsettings.json`.
- **Network / CORS / certificate error in the browser** -> make sure the API **https** profile is running and the
  dev certificate is trusted (`dotnet dev-certs https --trust`).
