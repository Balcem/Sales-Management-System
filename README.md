# Sales Management System - ASP.NET Core MVC

A complete web application for managing products and sales orders, built with ASP.NET Core 8.0 MVC, Entity Framework Core, and ASP.NET Core Identity for authentication.

## Features

### Authentication & Authorization
- User registration with validation
- Secure login/logout functionality
- Password requirements (minimum 6 characters, uppercase, lowercase, digit)
- Protected routes requiring authentication
- Session management with "Remember Me" option

### Product Management (CRUD)
- Create new products with name, description, price, stock quantity, and category
- View all products with search and category filtering
- Edit existing product details
- Delete products
- View detailed product information
- Low stock indicators (< 10 units)

### Order Management
- Create new orders by selecting multiple products
- Real-time order total calculation
- View order history
- View detailed order information
- Cancel pending orders (automatically restores stock)
- Order status tracking (Pending, Processing, Completed, Cancelled)

### Dashboard
- Statistics overview (total products, orders, low stock items)
- Recent products display
- Quick navigation to main features

## Technology Stack

- **Framework**: ASP.NET Core 8.0 MVC
- **ORM**: Entity Framework Core 8.0
- **Database**: SQL Server (LocalDB)
- **Authentication**: ASP.NET Core Identity
- **Frontend**: Bootstrap 5.3, Bootstrap Icons
- **Language**: C# 12

## Prerequisites

Before running this application, ensure you have:

1. **.NET 8.0 SDK** - [Download here](https://dotnet.microsoft.com/download/dotnet/8.0)
2. **SQL Server LocalDB** (included with Visual Studio) or SQL Server Express
3. **Visual Studio 2022** (recommended) or Visual Studio Code
4. **Git** (optional, for cloning)

## Installation & Setup

### Option 1: Using Visual Studio 2022

1. **Open the Project**
   - Double-click `SalesManagementSystem.sln` (if you create a solution file)
   - Or: Open Visual Studio → File → Open → Project/Solution → Select `SalesManagementSystem.csproj`

2. **Restore NuGet Packages**
   - Visual Studio will automatically restore packages
   - Or manually: Right-click solution → Restore NuGet Packages

3. **Update Database Connection String** (if needed)
   - Open `appsettings.json`
   - Modify the connection string if you're not using LocalDB:
   ```json
   "ConnectionStrings": {
     "DefaultConnection": "Server=(localdb)\\mssqllocaldb;Database=SalesManagementDB;Trusted_Connection=true;MultipleActiveResultSets=true;TrustServerCertificate=true"
   }
   ```

4. **Create Database**
   - Open Package Manager Console (Tools → NuGet Package Manager → Package Manager Console)
   - Run: `Add-Migration InitialCreate`
   - Run: `Update-Database`

5. **Run the Application**
   - Press F5 or click the "Run" button
   - The application will open in your default browser

### Option 2: Using Command Line

1. **Navigate to Project Directory**
   ```bash
   cd SalesManagementSystem
   ```

2. **Restore Dependencies**
   ```bash
   dotnet restore
   ```

3. **Create Database Migrations**
   ```bash
   dotnet ef migrations add InitialCreate
   dotnet ef database update
   ```

4. **Run the Application**
   ```bash
   dotnet run
   ```

5. **Access the Application**
   - Open your browser and navigate to: `https://localhost:5001` or `http://localhost:5000`
   - The exact URL will be displayed in the console

## Database Configuration

### Using LocalDB (Default)
The application is configured to use SQL Server LocalDB by default. No additional setup required if you have Visual Studio installed.

### Using SQL Server Express or Full SQL Server
Update the connection string in `appsettings.json`:

```json
{
  "ConnectionStrings": {
    "DefaultConnection": "Server=YOUR_SERVER_NAME;Database=SalesManagementDB;Trusted_Connection=true;MultipleActiveResultSets=true;TrustServerCertificate=true"
  }
}
```

For SQL Server Authentication:
```json
{
  "ConnectionStrings": {
    "DefaultConnection": "Server=YOUR_SERVER_NAME;Database=SalesManagementDB;User Id=YOUR_USERNAME;Password=YOUR_PASSWORD;MultipleActiveResultSets=true;TrustServerCertificate=true"
  }
}
```

## Project Structure

```
SalesManagementSystem/
├── Controllers/
│   ├── AccountController.cs      # Authentication & user management
│   ├── HomeController.cs          # Dashboard & home page
│   ├── ProductsController.cs      # Product CRUD operations
│   └── OrdersController.cs        # Order management
├── Data/
│   └── ApplicationDbContext.cs    # EF Core DbContext
├── Models/
│   ├── ApplicationUser.cs         # User entity
│   ├── Product.cs                 # Product entity
│   ├── Order.cs                   # Order entity
│   └── OrderItem.cs               # Order item entity
├── ViewModels/
│   ├── LoginViewModel.cs          # Login form model
│   ├── RegisterViewModel.cs       # Registration form model
│   └── CreateOrderViewModel.cs    # Order creation model
├── Views/
│   ├── Account/                   # Authentication views
│   ├── Home/                      # Dashboard views
│   ├── Products/                  # Product management views
│   ├── Orders/                    # Order management views
│   └── Shared/                    # Shared layouts & partials
├── appsettings.json               # Application configuration
└── Program.cs                     # Application entry point
```

## Usage Guide

### 1. Register a New Account
1. Click "Register" in the navigation bar
2. Fill in your details (Full Name, Email, Password)
3. Password must be at least 6 characters with uppercase, lowercase, and digit
4. Click "Register" to create your account

### 2. Login
1. Click "Login" in the navigation bar
2. Enter your email and password
3. Optionally check "Remember me" to stay logged in
4. Click "Login"

### 3. Manage Products
- **View Products**: Navigate to "Products" in the menu
- **Add Product**: Click "Add New Product" button
- **Edit Product**: Click the edit (pencil) icon next to any product
- **Delete Product**: Click the delete (trash) icon
- **Search**: Use the search box to filter products by name or description
- **Filter by Category**: Select a category from the dropdown

### 4. Create Orders
1. Navigate to "My Orders"
2. Click "Place New Order"
3. Select products and enter quantities
4. Add optional order notes
5. Review the total amount
6. Click "Place Order"

### 5. Manage Orders
- **View Orders**: Navigate to "My Orders"
- **View Details**: Click "View Details" on any order
- **Cancel Order**: Click "Cancel Order" for pending orders (stock will be restored)

## Default Settings

### Password Requirements
- Minimum length: 6 characters
- Must contain: uppercase letter, lowercase letter, and digit
- Special characters: optional
- Unique characters: minimum 1

### Session Settings
- Session timeout: 60 minutes
- Sliding expiration: enabled (resets on activity)

### Order Status Values
- **Pending**: Order placed, awaiting processing
- **Processing**: Order being prepared
- **Completed**: Order fulfilled
- **Cancelled**: Order cancelled by user

## Troubleshooting

### Database Connection Errors
**Problem**: Cannot connect to database
**Solution**:
- Verify SQL Server/LocalDB is installed
- Check connection string in `appsettings.json`
- Ensure database is created: `dotnet ef database update`

### Migration Errors
**Problem**: Migration commands fail
**Solution**:
```bash
# Remove existing migrations
dotnet ef migrations remove

# Create new migration
dotnet ef migrations add InitialCreate

# Update database
dotnet ef database update
```

### Port Already in Use
**Problem**: Port 5000/5001 is already in use
**Solution**:
- Change the port in `Properties/launchSettings.json`
- Or kill the process using the port

### Package Restore Fails
**Problem**: NuGet packages won't restore
**Solution**:
```bash
# Clear NuGet cache
dotnet nuget locals all --clear

# Restore packages
dotnet restore
```

## Security Features

- Password hashing using ASP.NET Core Identity
- HTTPS enforcement in production
- Anti-forgery tokens on all forms
- SQL injection prevention via Entity Framework
- XSS protection through Razor encoding
- CSRF protection enabled

## Future Enhancements

Potential features for future development:
- Role-based access control (Admin, User)
- Product images upload
- Shopping cart functionality
- Payment gateway integration
- Email notifications
- Export orders to PDF/Excel
- Advanced reporting and analytics
- Product reviews and ratings

## License

This project is provided as-is for educational and demonstration purposes.

## Support

For issues, questions, or contributions:
- Create an issue in the repository
- Contact the development team
- Check the documentation

## Version History

- **v1.0.0** (2025-01-08)
  - Initial release
  - User authentication
  - Product CRUD operations
  - Order management
  - Responsive UI with Bootstrap 5

---

**Built with ❤️ using ASP.NET Core MVC**
