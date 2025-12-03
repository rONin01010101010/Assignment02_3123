#!/bin/bash
echo "Testing API..."
RESULT=$(curl -s -X POST "http://localhost:5000/api/auth/signup" -H "Content-Type: application/json" -d '{"username":"quicktest1733170800","email":"qt1733170800@test.com","password":"test123"}')
echo "Signup: $RESULT"
TOKEN=$(echo $RESULT | grep -oP '"token":"\K[^"]+')
echo "Token: ${TOKEN:0:50}..."
echo ""
echo "Creating employee..."
curl -s -X POST "http://localhost:5000/api/employees" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $TOKEN" \
  -d '{"firstName":"Test","lastName":"User","email":"testuser@company.com","position":"Developer","department":"IT","salary":70000}'
