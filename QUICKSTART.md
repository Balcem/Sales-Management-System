# Quick Start Guide

## For Windows Users

1. **Open Command Prompt or PowerShell** in the project folder
2. **Run the setup script**:
   ```cmd
   setup.bat
   ```
3. Wait for setup to complete
4. The application will automatically start
5. Open your browser to: **https://localhost:5001**

## For Linux/Mac Users

1. **Open Terminal** in the project folder
2. **Run the setup script**:
   ```bash
   chmod +x setup.sh
   ./setup.sh
   ```
3. Wait for setup to complete
4. The application will automatically start
5. Open your browser to: **https://localhost:5001**

## Manual Setup (If scripts don't work)

```bash
# 1. Restore packages
dotnet restore

# 2. Install EF Core tools (if not installed)
dotnet tool install --global dotnet-ef

# 3. Create database
dotnet ef migrations add InitialCreate
dotnet ef database update

# 4. Run application
dotnet run
```

## First Steps After Launch

1. **Register a new account**
   - Click "Register" in the top menu
   - Fill in your details
   - Password must be at least 6 characters with uppercase, lowercase, and a digit

2. **Add some products**
   - Go to "Products" menu
   - Click "Add New Product"
   - Enter product details

3. **Create an order**
   - Go to "My Orders"
   - Click "Place New Order"
   - Select products and quantities
   - Click "Place Order"

## Troubleshooting

### "Database connection failed"
- Make sure SQL Server LocalDB is installed
- Try installing SQL Server Express if LocalDB isn't available
- Check the connection string in `appsettings.json`

### "Port already in use"
- Change the port in `Properties/launchSettings.json`
- Or stop the application using that port

### "EF Core tools not found"
```bash
dotnet tool install --global dotnet-ef
```

### Need Help?
- Check the full README.md for detailed documentation
- Review the code comments for understanding
- All controllers have XML documentation
