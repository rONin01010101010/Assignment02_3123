# Quick Start Guide

## 🚀 Fastest Way to Run the Application

### Using Docker (Recommended)

1. **Make sure Docker is running on your machine**

2. **Navigate to the project directory:**
   ```bash
   cd 101487858_comp3123_assignment
   ```

3. **Start all services:**
   ```bash
   docker-compose up --build
   ```

4. **Wait for all services to start** (this may take a few minutes the first time)

5. **Access the application:**
   - Frontend: http://localhost:3000
   - Backend API: http://localhost:5000
   - Mongo Express (Database UI): http://localhost:8081

### Using Local Development

#### Backend

```bash
cd backend
npm install
npm start
```

Backend will run on http://localhost:5000

#### Frontend

```bash
cd frontend
npm install
npm start
```

Frontend will run on http://localhost:3000

## 📝 First Steps

1. **Sign Up**
   - Go to http://localhost:3000
   - Click "Sign Up"
   - Create an account with username, email, and password

2. **Login**
   - Use your credentials to log in

3. **Manage Employees**
   - Add new employees
   - Search by department or position
   - Edit or delete existing employees
   - Upload profile pictures

## 🛑 Stop the Application

### With Docker

```bash
docker-compose down
```

### Without Docker

Press `Ctrl + C` in both terminal windows (backend and frontend)

## 📋 Default Test Credentials

After signing up, use your own credentials. There are no default users.

## 🔍 Troubleshooting

**Port already in use?**
```bash
# Stop all running containers
docker-compose down

# Or kill processes on specific ports
# Windows
netstat -ano | findstr :3000
taskkill /PID <PID> /F

# Mac/Linux
lsof -ti:3000 | xargs kill -9
```

**Need to reset the database?**
```bash
docker-compose down -v
docker-compose up --build
```

## 📚 More Information

See [README.md](./README.md) for complete documentation.

---

**Student ID**: 101487858
**Course**: COMP 3123 - Full Stack Development I
