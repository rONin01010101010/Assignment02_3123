# Employee Management System

**COMP 3123 - Full Stack Development I**
**Assignment 2 - Frontend Development (12%)**
**Student ID: 101487858**

## Table of Contents
- [Project Overview](#project-overview)
- [Features](#features)
- [Technology Stack](#technology-stack)
- [Project Structure](#project-structure)
- [Prerequisites](#prerequisites)
- [Installation & Setup](#installation--setup)
- [Running the Application](#running-the-application)
- [API Endpoints](#api-endpoints)
- [Screenshots](#screenshots)
- [Assignment Requirements Checklist](#assignment-requirements-checklist)

## Project Overview

This is a full-stack Employee Management System built with React.js frontend and Node.js/Express backend, using MongoDB as the database. The application allows users to manage employee records with full CRUD operations, authentication, file upload capabilities, and search functionality.

## Features

### Authentication
- User registration (signup) with validation
- User login with JWT token-based authentication
- Session management using localStorage
- Protected routes requiring authentication
- Logout functionality

### Employee Management
- **Create**: Add new employees with profile picture upload
- **Read**: View all employees in a table format
- **Update**: Edit employee information and profile pictures
- **Delete**: Remove employees with confirmation dialog
- **Search**: Search employees by department or position
- **View Details**: View complete employee information in a modal

### File Upload
- Profile picture upload for employees
- Image preview before upload
- File size validation (max 5MB)
- File type validation (images only)

### UI/UX
- Responsive Material-UI design
- Professional and clean interface
- Form validation with error messages
- Success/error notifications
- Loading states and spinners

## Technology Stack

### Frontend
- React.js 19.2.0
- React Router DOM 6.20.0
- Material-UI (MUI) 5.14.18
- Axios 1.6.2
- Context API for state management

### Backend
- Node.js
- Express.js 4.18.2
- MongoDB with Mongoose 8.0.0
- JWT for authentication
- Multer for file uploads
- Bcrypt.js for password hashing

### DevOps
- Docker & Docker Compose
- Mongo Express (Database UI)

## Project Structure

```
101487858_comp3123_assignment/
├── docker-compose.yml
├── README.md
├── frontend/
│   ├── Dockerfile
│   ├── package.json
│   ├── public/
│   └── src/
│       ├── components/
│       │   ├── DeleteConfirmDialog.js
│       │   ├── EmployeeDialog.js
│       │   ├── EmployeeViewDialog.js
│       │   └── PrivateRoute.js
│       ├── context/
│       │   └── AuthContext.js
│       ├── pages/
│       │   ├── EmployeeList.js
│       │   ├── Login.js
│       │   └── Signup.js
│       ├── services/
│       │   └── api.js
│       └── App.js
└── backend/
    ├── Dockerfile
    ├── package.json
    ├── server.js
    ├── models/
    │   ├── User.js
    │   └── Employee.js
    ├── routes/
    │   ├── auth.js
    │   └── employees.js
    ├── middleware/
    │   ├── auth.js
    │   └── upload.js
    └── uploads/
```

## Prerequisites

Before running this application, make sure you have the following installed:

- Node.js (v18 or higher)
- npm or yarn
- Docker and Docker Compose (for containerized deployment)
- MongoDB (if running locally without Docker)

## Installation & Setup

### Option 1: Using Docker (Recommended)

1. Clone the repository:
```bash
git clone <repository-url>
cd 101487858_comp3123_assignment
```

2. Run with Docker Compose:
```bash
docker-compose up --build
```

This will start:
- MongoDB on port 27017
- Backend API on port 5000
- Frontend on port 3000
- Mongo Express on port 8081

### Option 2: Local Development

#### Backend Setup

1. Navigate to backend directory:
```bash
cd backend
```

2. Install dependencies:
```bash
npm install
```

3. Create `.env` file with:
```env
PORT=5000
MONGODB_URI=mongodb://localhost:27017/employee_management
JWT_SECRET=your_jwt_secret_key_101487858_comp3123
NODE_ENV=development
```

4. Start the backend:
```bash
npm start
```

#### Frontend Setup

1. Navigate to frontend directory:
```bash
cd frontend
```

2. Install dependencies:
```bash
npm install
```

3. Create `.env` file with:
```env
REACT_APP_API_URL=http://localhost:5000/api
```

4. Start the frontend:
```bash
npm start
```

## Running the Application

### With Docker Compose

```bash
# Start all services
docker-compose up

# Start in detached mode
docker-compose up -d

# Stop all services
docker-compose down

# Rebuild and start
docker-compose up --build
```

### Access Points

- **Frontend**: http://localhost:3000
- **Backend API**: http://localhost:5000
- **Mongo Express**: http://localhost:8081 (username: admin, password: admin123)

## API Endpoints

### Authentication Endpoints

| Method | Endpoint | Description | Auth Required |
|--------|----------|-------------|---------------|
| POST | `/api/auth/signup` | Register new user | No |
| POST | `/api/auth/login` | Login user | No |

### Employee Endpoints

| Method | Endpoint | Description | Auth Required |
|--------|----------|-------------|---------------|
| GET | `/api/employees` | Get all employees | Yes |
| GET | `/api/employees/:id` | Get employee by ID | Yes |
| POST | `/api/employees` | Create new employee | Yes |
| PUT | `/api/employees/:id` | Update employee | Yes |
| DELETE | `/api/employees/:id` | Delete employee | Yes |
| GET | `/api/employees/search?department=X&position=Y` | Search employees | Yes |

## Usage Guide

### 1. Register a New Account
- Navigate to http://localhost:3000
- Click on "Sign Up"
- Fill in username, email, and password
- Submit the form

### 2. Login
- Enter your email and password
- Click "Sign In"

### 3. Manage Employees
- After login, you'll see the employee list
- **Add Employee**: Click "Add Employee" button
- **Search**: Select search criteria (Department/Position) and enter value
- **View**: Click eye icon to view full details
- **Edit**: Click edit icon to modify employee
- **Delete**: Click delete icon to remove employee

## Assignment Requirements Checklist

### Part I: Backend ✅
- [x] RESTful API with Node.js, Express, and MongoDB
- [x] User endpoints (signup, login)
- [x] Employee CRUD endpoints
- [x] Search endpoint by department/position
- [x] File upload support for profile pictures
- [x] Input validation and error handling
- [x] JWT authentication
- [x] Docker setup

### Part II: Frontend ✅
- [x] React app initialization (`101487858_comp3123_assignment2_reactjs`)
- [x] React Router for navigation (Login, Signup, Employees)
- [x] Login screen with validation
- [x] Signup screen with validation
- [x] Session management (localStorage)
- [x] Employee List with table format
- [x] Add Employee form
- [x] View Employee details
- [x] Update Employee form
- [x] Delete Employee functionality
- [x] Search by department/position
- [x] Profile picture upload
- [x] Material-UI styling
- [x] Responsive design
- [x] Logout functionality
- [x] Axios for API calls
- [x] GitHub repository setup

### Additional Features ✅
- [x] Context API for authentication state
- [x] Protected routes
- [x] Loading states
- [x] Error handling with user feedback
- [x] Form validation
- [x] Delete confirmation dialogs
- [x] Image preview on upload
- [x] Professional UI/UX design
- [x] Docker Compose orchestration
- [x] Mongo Express for database management

## Environment Variables

### Backend (.env)
```env
PORT=5000
MONGODB_URI=mongodb://mongodb:27017/employee_management
JWT_SECRET=your_jwt_secret_key_101487858_comp3123
NODE_ENV=development
```

### Frontend (.env)
```env
REACT_APP_API_URL=http://localhost:5000/api
```

## Troubleshooting

### Common Issues

1. **Port already in use**
   - Stop other services using ports 3000, 5000, or 27017
   - Or change ports in docker-compose.yml

2. **MongoDB connection failed**
   - Ensure MongoDB is running
   - Check MONGODB_URI in .env file

3. **CORS errors**
   - Ensure backend CORS is properly configured
   - Check API URL in frontend .env

4. **File upload fails**
   - Check file size (max 5MB)
   - Ensure file is an image type
   - Verify uploads directory exists and has write permissions

## Developer

**Student ID**: 101487858
**Course**: COMP 3123 - Full Stack Development I
**Assignment**: Assignment 2 - Frontend Development (12%)
**Submission Date**: Week 13 - Sunday, 30th November 2025

## License

This project is created for educational purposes as part of COMP 3123 coursework.
