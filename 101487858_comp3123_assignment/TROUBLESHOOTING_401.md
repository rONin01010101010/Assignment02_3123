# Fixing 401 Unauthorized Errors

## ✅ Solution Summary

The **401 error** means your authentication token is missing, invalid, or expired. Here's how to fix it:

---

## 🚀 Quick Fix (3 Steps)

### Step 1: Import the Updated Collection
1. Open Postman
2. Click **Import**
3. Select **Employee_Management_API_v2.postman_collection.json**
4. Click **Import**

### Step 2: Create an Environment
1. Click **Environments** (left sidebar)
2. Click **+** to create new environment
3. Name it: `Employee Management - Docker`
4. Add variable:
   - Name: `authToken`
   - Initial value: (leave empty)
   - Current value: (leave empty)
5. Click **Save**
6. **Select this environment** from the dropdown (top-right corner)

### Step 3: Run Signup to Get Fresh Token
1. In the collection, expand **🔐 Authentication**
2. Click **User Signup (Run This First!)**
3. Click **Send**
4. ✅ Check the response - you should see `"success": true`
5. ✅ Check the console - you should see "Token saved"
6. ✅ The token is now automatically saved to your environment!

---

## 🧪 Test It Works

After signup, try creating an employee:

1. Go to **👥 Employees → Create Employee**
2. Click **Send**
3. ✅ You should get a `201 Created` response with employee data

If you still get 401, continue below...

---

## 🔍 Why Does This Happen?

The 401 error occurs because:

1. **No Token**: You haven't run signup/login yet
2. **Expired Token**: Tokens expire after 24 hours
3. **Wrong Environment**: Token saved in different environment
4. **Different Database**: Docker uses separate MongoDB from local

---

## 🛠️ Detailed Troubleshooting

### Issue #1: "No token provided"

**Symptom:**
```json
{
  "success": false,
  "message": "No token provided, authorization denied"
}
```

**Solution:**
1. Make sure you selected the environment (top-right dropdown)
2. Run "User Signup" request
3. Check if `authToken` appears in your environment variables

### Issue #2: "Token is not valid"

**Symptom:**
```json
{
  "success": false,
  "message": "Token is not valid"
}
```

**Solutions:**

#### A. Get a Fresh Token
1. Run "User Signup (Run This First!)" - it generates unique credentials each time
2. Or edit the email in "User Signup" to make it unique:
   ```json
   {
     "username": "myuser123",
     "email": "myuser123@test.com",
     "password": "password123"
   }
   ```

#### B. Check Authorization Header
1. Go to any employee request
2. Click the **Authorization** tab
3. Make sure **Type** is set to **Bearer Token**
4. Make sure **Token** field shows `{{authToken}}`

### Issue #3: "Token has expired"

**Symptom:**
```json
{
  "success": false,
  "message": "Token has expired"
}
```

**Solution:**
Tokens expire after 24 hours. Just run "User Login" or "User Signup" again to get a new token.

### Issue #4: Environment Variables Not Saving

**Check:**
1. Click the **Environment Quick Look** icon (eye icon, top-right)
2. Verify `authToken` has a value
3. If empty, make sure:
   - You selected the correct environment
   - The signup/login request succeeded (status 200/201)
   - You're looking at "Current Value" not "Initial Value"

---

## 📋 Manual Token Setup (If Auto-Save Fails)

If the token isn't auto-saving:

### Method 1: Copy-Paste Token

1. Run "User Signup"
2. In the response body, find the `token` value:
   ```json
   {
     "success": true,
     "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9..."
   }
   ```
3. Copy the token (just the long string, no quotes)
4. Go to **Environments** → Your environment
5. Find the `authToken` variable
6. Paste the token in **Current Value**
7. Click **Save**

### Method 2: Use Collection Variables

1. Go to the collection settings (click ... next to collection name)
2. Click **Variables**
3. Add variable:
   - Key: `authToken`
   - Current Value: (paste your token here)
4. Save

---

## 🐛 Common Mistakes

### ❌ Using Old Token from Different Database
**Problem:** You created a user when running the backend locally, then started Docker.

**Solution:** Docker uses a separate MongoDB instance. Create a NEW user via "User Signup".

### ❌ Missing "Bearer" Prefix
**Problem:** Authorization header should be `Bearer <token>`, not just `<token>`.

**Solution:** The v2 collection handles this automatically. Make sure Authorization type is "Bearer Token".

### ❌ Token Copied with Extra Characters
**Problem:** Token has quotes or extra spaces.

**Solution:** Copy only the token string itself:
```
✅ Correct: eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
❌ Wrong: "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9..."
❌ Wrong:  eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
```

---

## ✅ Verification Checklist

Before making any employee request, verify:

- [ ] Docker Compose is running (`docker.exe compose ps`)
- [ ] Backend is healthy (http://localhost:5000 should respond)
- [ ] Environment is selected in Postman (top-right)
- [ ] `authToken` variable has a value (click eye icon to check)
- [ ] You ran "User Signup" or "User Login" successfully
- [ ] Response from signup/login was 200/201 (not 400/401)

---

## 🔧 Test from Command Line

If Postman still doesn't work, test with curl:

```bash
# Step 1: Signup and get token
curl -X POST "http://localhost:5000/api/auth/signup" \
  -H "Content-Type: application/json" \
  -d '{
    "username": "testuser999",
    "email": "test999@example.com",
    "password": "test123"
  }'

# Copy the token from response

# Step 2: Use token to create employee (replace YOUR_TOKEN)
curl -X POST "http://localhost:5000/api/employees" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer YOUR_TOKEN_HERE" \
  -d '{
    "firstName": "Test",
    "lastName": "User",
    "email": "testuser@company.com",
    "position": "Developer",
    "department": "IT",
    "salary": 70000
  }'
```

If this works but Postman doesn't, the issue is with Postman configuration.

---

## 📞 Still Having Issues?

If none of the above works:

1. Check backend logs:
   ```bash
   docker.exe compose logs backend --tail=50
   ```

2. Verify MongoDB is connected:
   - You should see "MongoDB connected successfully" in logs

3. Make sure no other service is using port 5000:
   ```bash
   lsof -i :5000  # Mac/Linux
   netstat -ano | findstr :5000  # Windows
   ```

4. Restart Docker containers:
   ```bash
   docker.exe compose restart
   ```

---

**Student ID**: 101487858
**Course**: COMP 3123 - Full Stack Development I
