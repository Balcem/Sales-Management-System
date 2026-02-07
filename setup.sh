#!/bin/bash

echo "============================================"
echo "Sales Management System - Setup Script"
echo "============================================"
echo ""

echo "[1/4] Restoring NuGet packages..."
dotnet restore
if [ $? -ne 0 ]; then
    echo "ERROR: Failed to restore packages"
    exit 1
fi
echo "SUCCESS: Packages restored"
echo ""

echo "[2/4] Building the project..."
dotnet build
if [ $? -ne 0 ]; then
    echo "ERROR: Build failed"
    exit 1
fi
echo "SUCCESS: Build completed"
echo ""

echo "[3/4] Creating database migrations..."
dotnet ef migrations add InitialCreate 2>/dev/null
if [ $? -ne 0 ]; then
    echo "WARNING: Migration may already exist or EF tools not installed"
    echo "Installing EF Core tools..."
    dotnet tool install --global dotnet-ef
    export PATH="$PATH:$HOME/.dotnet/tools"
    dotnet ef migrations add InitialCreate
fi
echo ""

echo "[4/4] Updating database..."
dotnet ef database update
if [ $? -ne 0 ]; then
    echo "ERROR: Database update failed"
    echo "Please check your SQL Server connection"
    exit 1
fi
echo "SUCCESS: Database created"
echo ""

echo "============================================"
echo "Setup completed successfully!"
echo "============================================"
echo ""
echo "To run the application:"
echo "  1. Run: dotnet run"
echo "  2. Open browser: https://localhost:5001"
echo ""
echo "Press Enter to start the application..."
read

dotnet run
