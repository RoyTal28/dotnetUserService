#!/bin/bash

# Test script for User Service API
# Make sure the service is running on http://localhost:8080

BASE_URL="http://localhost:8080/api/users"

echo "🚀 Testing User Service API..."
echo

# Test 1: Get all users (should be empty initially)
echo "📋 Test 1: Get all users"
curl -s -X GET "$BASE_URL" | jq '.' || echo "Response: $(curl -s -X GET "$BASE_URL")"
echo -e "\n"

# Test 2: Create a new user
echo "➕ Test 2: Create a new user"
USER_DATA='{
  "name": "John Doe",
  "address": "123 Main St, Anytown, USA",
  "email": "john.doe@example.com"
}'

RESPONSE=$(curl -s -X POST "$BASE_URL" \
  -H "Content-Type: application/json" \
  -d "$USER_DATA")

echo "$RESPONSE" | jq '.' 2>/dev/null || echo "Response: $RESPONSE"
USER_ID=$(echo "$RESPONSE" | jq -r '.id' 2>/dev/null)
echo -e "\n"

# Test 3: Get the created user
if [ "$USER_ID" != "null" ] && [ "$USER_ID" != "" ]; then
    echo "👤 Test 3: Get user by ID ($USER_ID)"
    curl -s -X GET "$BASE_URL/$USER_ID" | jq '.' || echo "Response: $(curl -s -X GET "$BASE_URL/$USER_ID")"
    echo -e "\n"

    # Test 4: Update the user
    echo "✏️  Test 4: Update user"
    UPDATE_DATA='{
      "id": '$USER_ID',
      "name": "John Smith",
      "address": "456 Oak Ave, Newtown, USA",
      "email": "john.smith@example.com"
    }'

    curl -s -X PUT "$BASE_URL/$USER_ID" \
      -H "Content-Type: application/json" \
      -d "$UPDATE_DATA"
    echo "User updated"
    echo -e "\n"

    # Test 5: Verify the update
    echo "🔍 Test 5: Verify user update"
    curl -s -X GET "$BASE_URL/$USER_ID" | jq '.' || echo "Response: $(curl -s -X GET "$BASE_URL/$USER_ID")"
    echo -e "\n"

    # Test 6: Get all users (should show the updated user)
    echo "📋 Test 6: Get all users (after update)"
    curl -s -X GET "$BASE_URL" | jq '.' || echo "Response: $(curl -s -X GET "$BASE_URL")"
    echo -e "\n"

    # Test 7: Delete the user
    echo "🗑️  Test 7: Delete user"
    curl -s -X DELETE "$BASE_URL/$USER_ID"
    echo "User deleted"
    echo -e "\n"

    # Test 8: Verify deletion
    echo "✅ Test 8: Verify user deletion"
    curl -s -X GET "$BASE_URL/$USER_ID" | jq '.' || echo "Response: $(curl -s -X GET "$BASE_URL/$USER_ID")"
    echo -e "\n"
fi

# Test 9: Test validation (invalid email)
echo "❌ Test 9: Test validation (invalid email)"
INVALID_DATA='{
  "name": "Invalid User",
  "address": "123 Test St",
  "email": "invalid-email"
}'

curl -s -X POST "$BASE_URL" \
  -H "Content-Type: application/json" \
  -d "$INVALID_DATA" | jq '.' || echo "Response: $(curl -s -X POST "$BASE_URL" -H "Content-Type: application/json" -d "$INVALID_DATA")"
echo -e "\n"

echo "🎉 API testing completed!"

