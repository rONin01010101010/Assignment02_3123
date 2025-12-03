#!/bin/bash

# Test script for Employee Management API
# Make sure Docker Compose is running first!

BASE_URL="http://localhost:5000"

echo "========================================="
echo "Testing Employee Management API"
echo "========================================="
echo ""

# Step 1: Create a new user
echo "1. Creating new user..."
SIGNUP_RESPONSE=$(curl -s -X POST "$BASE_URL/api/auth/signup" \
  -H "Content-Type: application/json" \
  -d '{
    "username": "testuser",
    "email": "test@example.com",
    "password": "password123"
  }')

echo "$SIGNUP_RESPONSE" | python3 -m json.tool 2>/dev/null || echo "$SIGNUP_RESPONSE"

# Extract token
TOKEN=$(echo "$SIGNUP_RESPONSE" | grep -o '"token":"[^"]*"' | cut -d'"' -f4)

if [ -z "$TOKEN" ]; then
  echo ""
  echo "❌ Failed to get token. User might already exist. Trying login..."
  echo ""

  # Step 2: Try to login instead
  echo "2. Logging in..."
  LOGIN_RESPONSE=$(curl -s -X POST "$BASE_URL/api/auth/login" \
    -H "Content-Type: application/json" \
    -d '{
      "email": "test@example.com",
      "password": "password123"
    }')

  echo "$LOGIN_RESPONSE" | python3 -m json.tool 2>/dev/null || echo "$LOGIN_RESPONSE"

  TOKEN=$(echo "$LOGIN_RESPONSE" | grep -o '"token":"[^"]*"' | cut -d'"' -f4)
fi

if [ -z "$TOKEN" ]; then
  echo ""
  echo "❌ Failed to authenticate. Please check the backend logs."
  exit 1
fi

echo ""
echo "✅ Token obtained: ${TOKEN:0:20}..."
echo ""

# Step 3: Create an employee
echo "3. Creating employee..."
CREATE_RESPONSE=$(curl -s -X POST "$BASE_URL/api/employees" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $TOKEN" \
  -d '{
    "firstName": "John",
    "lastName": "Doe",
    "email": "john.doe@company.com",
    "position": "Software Engineer",
    "department": "Engineering",
    "salary": 75000
  }')

echo "$CREATE_RESPONSE" | python3 -m json.tool 2>/dev/null || echo "$CREATE_RESPONSE"

EMPLOYEE_ID=$(echo "$CREATE_RESPONSE" | grep -o '"_id":"[^"]*"' | cut -d'"' -f4)

echo ""
echo "✅ Employee created with ID: $EMPLOYEE_ID"
echo ""

# Step 4: Get all employees
echo "4. Getting all employees..."
GET_ALL_RESPONSE=$(curl -s -X GET "$BASE_URL/api/employees" \
  -H "Authorization: Bearer $TOKEN")

echo "$GET_ALL_RESPONSE" | python3 -m json.tool 2>/dev/null || echo "$GET_ALL_RESPONSE"
echo ""

# Step 5: Search employees
echo "5. Searching employees by department (Engineering)..."
SEARCH_RESPONSE=$(curl -s -X GET "$BASE_URL/api/employees/search?department=Engineering" \
  -H "Authorization: Bearer $TOKEN")

echo "$SEARCH_RESPONSE" | python3 -m json.tool 2>/dev/null || echo "$SEARCH_RESPONSE"
echo ""

echo "========================================="
echo "✅ All tests completed!"
echo "========================================="
echo ""
echo "Your token for Postman: $TOKEN"
echo ""
