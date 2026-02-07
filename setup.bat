@echo off
echo ============================================
echo Sales Management System - Setup Script
echo ============================================
echo.

echo [1/4] Restoring NuGet packages...
dotnet restore
if %errorlevel% neq 0 (
    echo ERROR: Failed to restore packages
    pause
    exit /b %errorlevel%
)
echo SUCCESS: Packages restored
echo.

echo [2/4] Building the project...
dotnet build
if %errorlevel% neq 0 (
    echo ERROR: Build failed
    pause
    exit /b %errorlevel%
)
echo SUCCESS: Build completed
echo.

echo [3/4] Creating database migrations...
dotnet ef migrations add InitialCreate
if %errorlevel% neq 0 (
    echo WARNING: Migration may already exist or EF tools not installed
    echo Installing EF Core tools...
    dotnet tool install --global dotnet-ef
    dotnet ef migrations add InitialCreate
)
echo.

echo [4/4] Updating database...
dotnet ef database update
if %errorlevel% neq 0 (
    echo ERROR: Database update failed
    echo Please check your SQL Server connection
    pause
    exit /b %errorlevel%
)
echo SUCCESS: Database created
echo.

echo ============================================
echo Setup completed successfully!
echo ============================================
echo.
echo To run the application:
echo   1. Run: dotnet run
echo   2. Open browser: https://localhost:5001
echo.
echo Press any key to start the application...
pause > nul

dotnet run
