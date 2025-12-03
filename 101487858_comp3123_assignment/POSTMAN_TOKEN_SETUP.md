# How to Add Token in Postman - Step by Step

## 🚀 Method 1: Automatic (Recommended)

### Step 1: Create & Select Environment

1. In Postman, click **Environments** in the left sidebar
2. Click the **+** button to create new environment
3. Name it: `Employee API`
4. Click **Add Variable** and create these variables:
   ```
   Variable Name: authToken
   Type: default
   Initial Value: (leave empty)
   Current Value: (leave empty)
   ```
5. Click **Save** (top right)
6. **IMPORTANT**: Select this environment from the dropdown in the **top-right corner** of Postman

### Step 2: Get Fresh Token (Auto-Save)

1. In the collection, go to **🔐 Authentication → User Signup (Run This First!)**
2. Click **Send**
3. You should see response like:
   ```json
   {
     "success": true,
     "message": "User registered successfully",
     "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
     "user": {...}
   }
   ```
4. Check the **Console** (bottom of Postman) - you should see:
   ```
   ✅ Token saved: eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
   ```

### Step 3: Verify Token is Saved

1. Click the **👁️ eye icon** (top-right, next to environment dropdown)
2. Look for `authToken` variable
3. It should have a long string value starting with `eyJ...`
4. If you see it, you're ready! If not, see Method 2 below.

### Step 4: Test an Employee Endpoint

1. Go to **👥 Employees → Get All Employees**
2. Click on **Authorization** tab
3. Verify:
   - Type: **Bearer Token**
   - Token: `{{authToken}}`
4. Click **Send**
5. ✅ Should work now!

---

## 🔧 Method 2: Manual Token Setup

If auto-save isn't working, follow these steps:

### Step 1: Get the Token

1. Run **User Signup** or **User Login** request
2. In the response, find and **copy** the token value:
   ```json
   {
     "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOiI2OTJmODI2ZGQ2Y2E1NWU2MmZjMjcyOGIiLCJ1c2VybmFtZSI6ImRvY2tlcnVzZXIiLCJlbWFpbCI6ImRvY2tlckBleGFtcGxlLmNvbSIsImlhdCI6MTc2NDcyMTI2MSwiZXhwIjoxNzY0ODA3NjYxfQ.Idsf25vZg7fKilib8lfqqZl184K03asnXrc001kevsc"
   }
   ```
   **Copy only the token string** (the long text after `"token":`) - **without quotes!**

### Step 2: Add to Environment Variable

1. Click **Environments** in left sidebar
2. Click on your environment name (e.g., "Employee API")
3. Find the `authToken` row
4. In the **Current Value** column, paste your token
5. Click **Save**

### Step 3: Configure Request Authorization

For EVERY employee request:

1. Click on the request (e.g., "Get All Employees")
2. Go to **Authorization** tab
3. From the **Type** dropdown, select **Bearer Token**
4. In the **Token** field, type: `{{authToken}}`
   - Make sure to include the curly braces!
   - This tells Postman to use the variable value

---

## 🎯 Method 3: Direct Token in Each Request (Quick Test)

If you just want to test one request quickly:

1. Get your token from signup/login response
2. Go to any employee request
3. Click **Authorization** tab
4. Type: **Bearer Token**
5. Token: Paste your actual token (the long string)
6. Click **Send**

**Note**: This method requires pasting token in EVERY request. Use Method 1 or 2 for easier workflow.

---

## ✅ Verification Checklist

Before testing employee endpoints, verify:

- [ ] Environment is created and **selected** (check top-right dropdown)
- [ ] `authToken` variable exists in your environment
- [ ] `authToken` has a value (check with 👁️ eye icon)
- [ ] Token value starts with `eyJ` (this is valid JWT format)
- [ ] Request Authorization tab shows:
  - Type: **Bearer Token**
  - Token: `{{authToken}}`
- [ ] You ran signup/login recently (tokens expire in 24 hours)

---

## 🐛 Common Mistakes & Solutions

### ❌ "Token is not valid"

**Possible Causes:**

1. **Wrong JWT Secret**
   - Solution: Make sure Docker is running, not local server
   - Restart Docker: `docker.exe compose restart`

2. **Token from different database**
   - Solution: Run "User Signup" again to get fresh token

3. **Token copied with quotes**
   - Wrong: `"eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9..."`
   - Correct: `eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...`

4. **Token has extra spaces**
   - Check there's no space before or after the token
   - Token should be: `eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...`
   - Not: ` eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9... `

5. **Using wrong Authorization type**
   - Must be "Bearer Token", not "Basic Auth" or "API Key"

6. **Token variable not interpolating**
   - Make sure you typed `{{authToken}}` with double curly braces
   - Check the environment is selected

### ❌ "No token provided"

**Cause**: Authorization header is missing

**Solutions:**

1. Check Authorization tab is set to **Bearer Token**
2. Token field has `{{authToken}}`
3. Environment is selected (top-right)
4. Variable `authToken` has a value

### ❌ Token is empty in environment

**Cause**: Signup didn't save the token

**Solutions:**

1. Make sure environment is selected BEFORE running signup
2. Check the Test Script in signup request has the save code
3. Manually copy-paste token from response (Method 2)

---

## 📸 Visual Guide

### Where to Find Each Element:

**Environment Selector:**
- Top-right corner of Postman
- Dropdown that says "No Environment" or your environment name
- Click to select your environment

**Eye Icon (Quick Look):**
- Next to environment dropdown
- Click to see all environment variables and their values
- Verify `authToken` has a value

**Authorization Tab:**
- In each request, below the URL bar
- Tabs: Params | Authorization | Headers | Body | ...
- Click "Authorization"

**Type Dropdown:**
- In Authorization tab
- First dropdown on the left
- Select "Bearer Token"

**Token Field:**
- In Authorization tab, after selecting Bearer Token
- Large text input field
- Type `{{authToken}}` or paste actual token

---

## 🧪 Test It Works

After setting up, test with this request:

```
GET http://localhost:5000/api/employees
Authorization: Bearer {{authToken}}
```

**Expected Response (200 OK):**
```json
{
  "success": true,
  "count": 0,
  "data": []
}
```

**If you get 401:**
1. Check token is in environment (eye icon)
2. Check environment is selected
3. Run "User Signup" to get fresh token
4. Verify Authorization type is "Bearer Token"

---

## 🎓 Pro Tips

1. **Keep Console Open**: View → Show Postman Console
   - See what's being sent/received
   - Check if token is actually in the request

2. **Token Expiry**: Tokens last 24 hours
   - If you get 401 after working fine, token probably expired
   - Just run "User Signup" or "User Login" again

3. **Multiple Environments**: Create separate environments for:
   - Docker (http://localhost:5000)
   - Production (if deployed)
   - Local dev (if running without Docker)

4. **Collection Variables**: As alternative to environments
   - Click collection → Variables tab
   - Add `authToken` there
   - Works without selecting environment

---

## 📞 Still Not Working?

If you've tried everything and still get "Token is not valid":

### Debug Steps:

1. **Get a fresh token via terminal:**
   ```bash
   curl -X POST "http://localhost:5000/api/auth/signup" \
     -H "Content-Type: application/json" \
     -d '{
       "username": "debug123",
       "email": "debug123@test.com",
       "password": "test123"
     }'
   ```

2. **Copy the token from response**

3. **Test with curl:**
   ```bash
   curl -X GET "http://localhost:5000/api/employees" \
     -H "Authorization: Bearer YOUR_TOKEN_HERE"
   ```

4. **If curl works but Postman doesn't:**
   - Problem is with Postman setup
   - Try Method 3 (paste token directly)
   - Check Postman isn't adding extra characters

5. **If curl also fails:**
   - Backend issue
   - Check Docker logs: `docker.exe compose logs backend`
   - Verify JWT_SECRET matches

---

## ✨ Quick Reference Card

| What | Where | Value |
|------|-------|-------|
| Environment | Top-right dropdown | Select "Employee API" |
| Token Variable | Environments → authToken | Long string starting with `eyJ` |
| Authorization Type | Request → Authorization tab | Bearer Token |
| Token Field | Authorization tab | `{{authToken}}` |
| Get Fresh Token | Run "User Signup" request | Auto-saves to environment |
| Verify Token | Click 👁️ icon | Check authToken has value |

---

**Student ID**: 101487858
**Course**: COMP 3123 - Full Stack Development I
