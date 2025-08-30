#!/bin/bash
BASE_URL="http://localhost:8080"

echo "Registering user..."
curl -s -X POST "$BASE_URL/register" \
  -d '{"Username":"alice","Password":"secret"}' \
  -H "Content-Type: application/json"
echo -e "\n"

echo "Logging in..."
LOGIN_RESPONSE=$(curl -s -X POST "$BASE_URL/login" \
  -d '{"Username":"alice","Password":"secret"}' \
  -H "Content-Type: application/json")

echo "Login response: $LOGIN_RESPONSE"
TOKEN=$(echo $LOGIN_RESPONSE | sed -E 's/.*"token":"([^"]+)".*/\1/')
REFRESH=$(echo $LOGIN_RESPONSE | sed -E 's/.*"refreshToken":"([^"]+)".*/\1/')
echo "Extracted token: $TOKEN"
echo "Extracted refresh token: $REFRESH"
echo -e "\n"

echo "Refreshing token..."
REFRESH_RESPONSE=$(curl -s -X POST "$BASE_URL/refresh" \
  -d "{\"username\":\"alice\",\"refreshToken\":\"$REFRESH\"}" \
  -H "Content-Type: application/json")
echo "Refresh response: $REFRESH_RESPONSE"
echo -e "\n"

echo "Logging out..."
curl -s -X POST "$BASE_URL/logout" \
  -d '{"username":"alice"}' \
  -H "Content-Type: application/json"
echo -e "\n"

read -p "Press Enter to exit..."

