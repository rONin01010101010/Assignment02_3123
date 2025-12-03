# Postman API Testing Guide

## 📥 Importing the Collection

1. Open Postman
2. Click **Import** button (top-left)
3. Select **Employee_Management_API.postman_collection.json**
4. Click **Import**

## 🔧 Setup Environment Variables

### Option 1: Create Environment (Recommended)
1. Click **Environments** in left sidebar
2. Click **+** to create new environment
3. Name it "Employee Management - Local"
4. Add these variables:
   - `baseUrl`: `http://localhost:5000`
   - `authToken`: (leave empty - auto-populated on login)
   - `employeeId`: (leave empty - auto-populated when creating employee)
5. Click **Save**
6. Select this environment from dropdown (top-right)

### Option 2: Use Collection Variables
The collection already has `baseUrl` set to `http://localhost:5000`. The `authToken` and `employeeId` will be automatically saved to the environment when you login/create employees.

## 🚀 Testing Workflow

### Step 1: Register a User
1. Go to **Authentication → User Signup**
2. The request body is pre-filled with example data
3. Modify the username/email/password if desired
4. Click **Send**
5. ✅ On success (201), the token is **automatically saved** to environment variable `authToken`

### Step 2: Login (Optional if you already signed up)
1. Go to **Authentication → User Login**
2. Use the same email/password from signup
3. Click **Send**
4. ✅ Token is automatically saved

### Step 3: Create Employees

#### Without Profile Picture:
1. Go to **Employees → Create Employee (JSON)**
2. Modify the employee details in the body
3. Click **Send**
4. ✅ Employee ID is automatically saved to `employeeId` variable

#### With Profile Picture:
1. Go to **Employees → Create Employee (with Profile Picture)**
2. Fill in the form-data fields
3. For `profilePicture`, click **Select Files** and choose an image (JPG, PNG, GIF)
4. Click **Send**
5. ✅ Employee ID is automatically saved

### Step 4: Get Employees
1. **Get All Employees** - Returns all employees
2. **Search by Department** - Change `?department=IT` to your desired department
3. **Search by Position** - Change `?position=Developer` to your desired position
4. **Get Employee by ID** - Uses the `{{employeeId}}` variable

### Step 5: Update Employee

#### Update Fields Only:
1. Go to **Employees → Update Employee (JSON)**
2. Modify only the fields you want to update
3. Click **Send**

#### Update with New Profile Picture:
1. Go to **Employees → Update Employee (with Profile Picture)**
2. Add fields you want to update
3. Select a new image for `profilePicture`
4. Click **Send**

### Step 6: Delete Employee
1. Go to **Employees → Delete Employee**
2. Make sure `employeeId` is set in environment
3. Click **Send**

## 🔑 Authentication

All employee endpoints require authentication. The collection automatically:
- Saves the token when you signup/login
- Includes the token in the `Authorization` header as `Bearer {{authToken}}`

If you get a 401 error, your token may have expired (24 hours). Simply login again.

## 📝 API Endpoints Summary

### Authentication (Public)
- `POST /api/auth/signup` - Register new user
- `POST /api/auth/login` - Login user

### Employees (Protected - Requires Auth Token)
- `GET /api/employees` - Get all employees
- `GET /api/employees/search?department=IT&position=Developer` - Search employees
- `GET /api/employees/:id` - Get single employee
- `POST /api/employees` - Create employee (supports file upload)
- `PUT /api/employees/:id` - Update employee (supports file upload)
- `DELETE /api/employees/:id` - Delete employee

## 💡 Tips

1. **Auto-Save Tokens**: The collection scripts automatically save tokens and IDs to environment variables
2. **File Uploads**: Use form-data for endpoints that support profile pictures
3. **Partial Updates**: When updating, you only need to include fields you want to change
4. **Search Queries**: Searches are case-insensitive and support partial matches
5. **View Response**: Check the response body to see the data structure

## 🐛 Troubleshooting

### 401 Unauthorized
- Make sure you've logged in (token expires after 24 hours)
- Check that the Authorization header is set to `Bearer {{authToken}}`

### 404 Not Found
- Verify the `employeeId` is set in environment variables
- Check if the employee exists in the database

### 400 Bad Request
- Check the request body format
- Ensure required fields are provided
- Validate email format

### 500 Server Error
- Check if the backend server is running
- Verify MongoDB connection
- Check backend console logs for details

## 🔍 Sample Test Data

### User
```json
{
    "username": "testuser",
    "email": "test@example.com",
    "password": "password123"
}
```

### Employee
```json
{
    "firstName": "John",
    "lastName": "Doe",
    "email": "john.doe@company.com",
    "position": "Software Engineer",
    "department": "Engineering",
    "salary": 75000,
    "dateOfJoining": "2024-01-15"
}
```

## 📊 Environment Variables Reference

| Variable | Description | Auto-Set |
|----------|-------------|----------|
| `baseUrl` | API base URL | ❌ Manual |
| `authToken` | JWT authentication token | ✅ Auto (on login/signup) |
| `employeeId` | Last created/fetched employee ID | ✅ Auto (on create) |

---

**Student ID**: 101487858
**Course**: COMP 3123 - Full Stack Development I
