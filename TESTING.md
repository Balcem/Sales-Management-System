# Testing Guide - Sales Management System

## Manual Testing Scenarios

### 1. User Registration & Authentication

#### Test Case 1.1: Successful Registration
**Steps:**
1. Navigate to Register page
2. Enter valid details:
   - Full Name: "John Doe"
   - Email: "john@example.com"
   - Password: "Test123"
   - Confirm Password: "Test123"
3. Click "Register"

**Expected Result:**
- User is created
- Automatically logged in
- Redirected to home page
- Success message displayed
- User name appears in navigation

#### Test Case 1.2: Registration with Invalid Email
**Steps:**
1. Navigate to Register page
2. Enter invalid email: "notanemail"
3. Fill other fields correctly
4. Click "Register"

**Expected Result:**
- Validation error for email format
- Form not submitted
- Error message displayed

#### Test Case 1.3: Registration with Weak Password
**Steps:**
1. Navigate to Register page
2. Enter password: "weak" (no uppercase, no digit)
3. Fill other fields correctly
4. Click "Register"

**Expected Result:**
- Validation error for password requirements
- Error message explaining requirements
- Form not submitted

#### Test Case 1.4: Registration with Mismatched Passwords
**Steps:**
1. Navigate to Register page
2. Password: "Test123"
3. Confirm Password: "Test456"
4. Click "Register"

**Expected Result:**
- Validation error: passwords don't match
- Form not submitted

#### Test Case 1.5: Successful Login
**Steps:**
1. Navigate to Login page
2. Enter registered email and password
3. Click "Login"

**Expected Result:**
- User logged in
- Redirected to home/dashboard
- Success message
- Navigation shows user menu

#### Test Case 1.6: Login with Wrong Password
**Steps:**
1. Navigate to Login page
2. Enter correct email, wrong password
3. Click "Login"

**Expected Result:**
- Error message: "Invalid login attempt"
- User remains on login page
- Not logged in

#### Test Case 1.7: Logout
**Steps:**
1. While logged in, click user dropdown
2. Click "Logout"

**Expected Result:**
- User logged out
- Session terminated
- Redirected to home page
- Navigation shows Login/Register

### 2. Product Management

#### Test Case 2.1: View Products List
**Steps:**
1. Login
2. Navigate to Products
3. View the list

**Expected Result:**
- Table displays all products
- Shows name, description, price, stock, category
- Action buttons visible
- Low stock items highlighted in red

#### Test Case 2.2: Create Product Successfully
**Steps:**
1. Navigate to Products > Add New Product
2. Enter:
   - Name: "Laptop"
   - Description: "High-performance laptop"
   - Price: 999.99
   - Stock: 50
   - Category: "Electronics"
3. Click "Create Product"

**Expected Result:**
- Product created in database
- Redirected to products list
- Success message displayed
- New product visible in list

#### Test Case 2.3: Create Product with Invalid Price
**Steps:**
1. Navigate to Products > Add New Product
2. Enter negative price: -10
3. Fill other fields
4. Click "Create Product"

**Expected Result:**
- Validation error
- Price must be between 0.01 and 1,000,000
- Form not submitted

#### Test Case 2.4: Edit Product
**Steps:**
1. Navigate to Products
2. Click Edit on any product
3. Change name and price
4. Click "Save Changes"

**Expected Result:**
- Product updated in database
- UpdatedAt timestamp set
- Redirected to products list
- Success message
- Changes visible

#### Test Case 2.5: Delete Product
**Steps:**
1. Navigate to Products
2. Click Delete on a product with no orders
3. Confirm deletion

**Expected Result:**
- Confirmation page shown
- After confirming, product deleted
- Redirected to products list
- Success message
- Product no longer in list

#### Test Case 2.6: Search Products
**Steps:**
1. Navigate to Products
2. Enter search term in search box
3. Click Search

**Expected Result:**
- List filtered to matching products
- Search by name or description
- Other products hidden
- Can clear search

#### Test Case 2.7: Filter by Category
**Steps:**
1. Navigate to Products
2. Select category from dropdown
3. Click Search

**Expected Result:**
- Only products in selected category shown
- Other products hidden
- Can select "All Categories"

### 3. Order Management

#### Test Case 3.1: View Orders (Empty State)
**Steps:**
1. Login with new user
2. Navigate to My Orders

**Expected Result:**
- Message: "No Orders Yet"
- Button to create first order
- No orders listed

#### Test Case 3.2: Create Order Successfully
**Steps:**
1. Navigate to My Orders > Place New Order
2. Select product quantities:
   - Product 1: Quantity 2
   - Product 2: Quantity 1
3. Add notes: "Urgent delivery"
4. Click "Place Order"

**Expected Result:**
- Order created
- Stock reduced for selected products
- Total calculated correctly
- Redirected to order details
- Success message
- Order shows as "Pending"

#### Test Case 3.3: Create Order Exceeding Stock
**Steps:**
1. Navigate to Create Order
2. Enter quantity > available stock
3. Try to submit

**Expected Result:**
- Validation prevents submission
- Max quantity enforced
- Error message about stock

#### Test Case 3.4: Create Order with Zero Items
**Steps:**
1. Navigate to Create Order
2. Leave all quantities at 0
3. Click "Place Order"

**Expected Result:**
- Submit button disabled
- Cannot create empty order

#### Test Case 3.5: View Order Details
**Steps:**
1. Navigate to My Orders
2. Click "View Details" on any order

**Expected Result:**
- Complete order information displayed
- All items shown with prices
- Total matches sum of items
- Status visible
- Timestamps shown

#### Test Case 3.6: Cancel Pending Order
**Steps:**
1. Navigate to My Orders
2. Click "Cancel Order" on pending order
3. Confirm cancellation

**Expected Result:**
- Confirmation page shown
- After confirming:
  - Order status → "Cancelled"
  - Stock restored for all items
  - Success message
  - Redirected to orders list

#### Test Case 3.7: Cannot Cancel Non-Pending Order
**Steps:**
1. View orders list
2. Check completed/cancelled orders

**Expected Result:**
- No "Cancel Order" button for completed orders
- No "Cancel Order" button for already cancelled orders
- Button only on pending orders

### 4. Dashboard/Home Page

#### Test Case 4.1: Guest View
**Steps:**
1. Visit home page without logging in

**Expected Result:**
- Welcome message
- Feature highlights
- Register and Login buttons
- No statistics or recent products

#### Test Case 4.2: Authenticated User View
**Steps:**
1. Login
2. View home page

**Expected Result:**
- Statistics cards displayed:
  - Total products
  - Total orders
  - Low stock count
- Recent products section
- Quick navigation buttons

### 5. Security & Access Control

#### Test Case 5.1: Protected Routes
**Steps:**
1. Without logging in, try to access:
   - /Products
   - /Orders

**Expected Result:**
- Redirected to login page
- After login, returned to intended page

#### Test Case 5.2: User Order Isolation
**Steps:**
1. Login as User A
2. Note order IDs
3. Logout
4. Login as User B
5. Try to access User A's order URL directly

**Expected Result:**
- Cannot view other users' orders
- 404 or Access Denied
- User B only sees their own orders

#### Test Case 5.3: SQL Injection Prevention
**Steps:**
1. Try entering SQL in search: `'; DROP TABLE Products; --`
2. Try SQL in form fields

**Expected Result:**
- Treated as literal text
- No SQL execution
- No database damage

#### Test Case 5.4: XSS Prevention
**Steps:**
1. Try entering script in product name: `<script>alert('XSS')</script>`
2. Save and view

**Expected Result:**
- Script not executed
- Displayed as text
- HTML encoded

### 6. Data Validation

#### Test Case 6.1: Required Fields
**Steps:**
1. Try to submit forms with empty required fields

**Expected Result:**
- Validation errors shown
- Cannot submit until filled
- Clear error messages

#### Test Case 6.2: Field Length Limits
**Steps:**
1. Try entering text longer than max length
2. Example: 200-character product name

**Expected Result:**
- Validation error
- Max length enforced
- Cannot exceed limit

#### Test Case 6.3: Number Range Validation
**Steps:**
1. Try entering out-of-range numbers
2. Price: 0 or 10000000
3. Stock: -5

**Expected Result:**
- Validation errors
- Range limits enforced
- Helpful error messages

### 7. User Experience

#### Test Case 7.1: Responsive Design - Mobile
**Steps:**
1. Resize browser to mobile size
2. Navigate through all pages

**Expected Result:**
- Layout adapts to small screen
- Navigation menu collapses
- Tables become scrollable
- Buttons remain accessible

#### Test Case 7.2: Responsive Design - Tablet
**Steps:**
1. Resize to tablet size
2. Check all pages

**Expected Result:**
- Proper layout for medium screens
- Cards arrange appropriately
- Good use of space

#### Test Case 7.3: Success Messages
**Steps:**
1. Perform any create/update/delete operation
2. Check for feedback

**Expected Result:**
- Green success alert appears
- Auto-dismisses after time
- Clear, specific message

#### Test Case 7.4: Error Messages
**Steps:**
1. Cause validation errors
2. Try invalid operations

**Expected Result:**
- Red error alerts shown
- Clear explanation of problem
- Guidance on how to fix

### 8. Performance

#### Test Case 8.1: Large Product List
**Steps:**
1. Create 100+ products
2. Navigate to products page
3. Observe load time

**Expected Result:**
- Page loads in reasonable time (<3 seconds)
- Pagination or efficient rendering
- No browser freezing

#### Test Case 8.2: Search Performance
**Steps:**
1. Search with various terms
2. Check response time

**Expected Result:**
- Search returns quickly
- Results accurate
- No lag

### 9. Business Logic

#### Test Case 9.1: Stock Management
**Steps:**
1. Note product stock: 10 units
2. Create order with 3 units
3. Check product stock
4. Cancel order
5. Check stock again

**Expected Result:**
- After order: Stock = 7
- After cancellation: Stock = 10
- Accurate tracking throughout

#### Test Case 9.2: Order Total Calculation
**Steps:**
1. Create order with multiple items
2. Manually calculate total
3. Compare with system total

**Expected Result:**
- Totals match exactly
- Proper decimal precision
- Currency formatted correctly

#### Test Case 9.3: Low Stock Warning
**Steps:**
1. Create product with 5 units (< 10)
2. View products list

**Expected Result:**
- Red badge on stock count
- Visual warning indicator
- Dashboard shows in low stock count

### 10. Edge Cases

#### Test Case 10.1: Concurrent Order Creation
**Steps:**
1. Two users try to order last item simultaneously

**Expected Result:**
- Only one order succeeds
- Other gets stock error
- No negative stock

#### Test Case 10.2: Browser Back Button
**Steps:**
1. Submit a form
2. Click browser back button
3. Try to resubmit

**Expected Result:**
- No duplicate submissions
- Proper handling of back navigation
- Anti-forgery tokens prevent double-post

#### Test Case 10.3: Session Timeout
**Steps:**
1. Login
2. Wait 60+ minutes
3. Try to perform action

**Expected Result:**
- Session expired
- Redirected to login
- Can log back in

## Automated Testing Opportunities

### Unit Tests
- Product validation logic
- Order calculation logic
- Stock management methods
- User authentication logic

### Integration Tests
- Database operations
- Controller actions
- Authentication flow
- Order placement flow

### UI Tests (Selenium)
- Complete user workflows
- Form submissions
- Navigation paths
- Responsive design checks

## Testing Checklist

Before deployment, verify:
- [ ] All CRUD operations work
- [ ] Authentication flows properly
- [ ] Validation prevents bad data
- [ ] Security measures in place
- [ ] Responsive on all devices
- [ ] Error handling works
- [ ] Success messages display
- [ ] Database transactions atomic
- [ ] No SQL injection possible
- [ ] No XSS vulnerabilities
- [ ] Stock management accurate
- [ ] Price calculations correct
- [ ] User isolation enforced
- [ ] Session management secure
- [ ] Performance acceptable

## Bug Reporting Template

When reporting bugs, include:

**Title:** Brief description

**Steps to Reproduce:**
1. Step 1
2. Step 2
3. ...

**Expected Behavior:**
What should happen

**Actual Behavior:**
What actually happens

**Environment:**
- Browser: Chrome 120
- OS: Windows 11
- Screen Size: 1920x1080

**Screenshots:**
If applicable

**Severity:**
- Critical / High / Medium / Low

**Additional Notes:**
Any other relevant information
