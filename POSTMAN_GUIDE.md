# Postman Collection Guide

This guide explains how to use the User Service API Postman collection for testing and development.

## Files Included

- `UserService.postman_collection.json` - Main collection with all API endpoints
- `UserService.postman_environment.json` - Local development environment
- `UserService.postman_environment_production.json` - Production environment template

## Quick Start

### 1. Import Collection and Environment

1. Open Postman
2. Click **Import** button (top left)
3. Drag and drop or select these files:
   - `UserService.postman_collection.json`
   - `UserService.postman_environment.json`
4. Select the **"User Service - Local Development"** environment from the dropdown (top right)

### 2. Start the API Service

Make sure your User Service is running:

```bash
# Using Docker Compose (recommended)
docker compose up --build

# Or run locally
dotnet run
```

The API should be available at `http://localhost:8080`

### 3. Run the Collection

#### Option A: Run Individual Requests
1. Expand the **"Users"** folder
2. Click on **"Get All Users"** to start
3. Click **Send** button
4. Continue with **"Create User"**, **"Get User by ID"**, etc.

#### Option B: Run Entire Collection
1. Click on the collection name **"User Service API"**
2. Click **"Run collection"** button
3. Select which requests to run
4. Click **"Run User Service API"**

## Collection Structure

### 📁 Users (CRUD Operations)
- **GET** Get All Users - Retrieve all users
- **POST** Create User - Create a new user
- **GET** Get User by ID - Retrieve specific user
- **PUT** Update User - Update existing user
- **DELETE** Delete User - Remove user

### 📁 Error Scenarios
- **GET** Get Non-existent User (404 test)
- **POST** Create User - Invalid Email (400 test)
- **POST** Create User - Missing Required Fields (400 test)
- **PUT** Update Non-existent User (404 test)
- **DELETE** Delete Non-existent User (404 test)

### 📁 Bulk Operations
- **POST** Create Multiple Users - Generate random test data

## Automated Testing Features

### Test Scripts
Each request includes automated tests that verify:
- ✅ Correct HTTP status codes
- ✅ Response data structure
- ✅ Response time performance
- ✅ Data validation
- ✅ Error message content

### Dynamic Variables
The collection automatically manages variables:
- `{{userId}}` - Stores created user ID for subsequent requests
- `{{baseUrl}}` - API base URL (configurable per environment)
- `{{bulkUserIds}}` - Tracks multiple user IDs for cleanup

### Random Data Generation
Uses Postman's built-in variables for testing:
- `{{$randomFullName}}` - Random full names
- `{{$randomEmail}}` - Random email addresses
- `{{$randomStreetAddress}}` - Random addresses
- `{{$randomCity}}` - Random city names

## Environment Variables

### Local Development Environment
```json
{
  "baseUrl": "http://localhost:8080",
  "testUserEmail": "test.user@example.com",
  "testUserName": "Test User",
  "testUserAddress": "123 Test Street, Test City, TC 12345"
}
```

### Production Environment
Update the production environment file with your actual production URL:
```json
{
  "baseUrl": "https://your-production-domain.com"
}
```

## Common Workflows

### 1. Basic CRUD Testing
Run requests in this order:
1. **Get All Users** (should return empty array initially)
2. **Create User** (creates user, stores ID)
3. **Get User by ID** (retrieves the created user)
4. **Update User** (modifies the user data)
5. **Get User by ID** (verify the update)
6. **Delete User** (removes the user)
7. **Get User by ID** (should return 404)

### 2. Validation Testing
Test data validation with error scenarios:
1. **Create User - Invalid Email**
2. **Create User - Missing Required Fields**
3. **Update Non-existent User**

### 3. Load Testing
Use the bulk operations folder:
1. Run **Create Multiple Users** several times
2. Run **Get All Users** to see all created users
3. Manually clean up test data if needed

## Tips and Best Practices

### 🔧 Debugging
- Check the **Console** tab (bottom) for detailed logs
- Use **Tests** tab to see test results
- Enable **"Persist responses for this session"** in settings

### 🚀 Performance Testing
- Monitor response times in test results
- Use **Collection Runner** for batch testing
- Set up **Monitors** for continuous testing

### 🔒 Security Testing
- Test with invalid/malicious input data
- Verify proper error messages (no sensitive data leakage)
- Test rate limiting if implemented

### 🧹 Cleanup
- Delete test users after testing
- Reset environment variables between test runs
- Use the **Pre-request Script** tab for setup code

## Troubleshooting

### Common Issues

**❌ Connection Refused**
- Ensure the API service is running
- Check the `baseUrl` in your environment
- Verify port 8080 is not blocked

**❌ 500 Internal Server Error**
- Check API logs for detailed error messages
- Ensure PostgreSQL database is running
- Verify database connection string

**❌ Tests Failing**
- Check response format matches expected structure
- Verify test data meets validation requirements
- Review console logs for detailed error information

**❌ Variables Not Working**
- Ensure correct environment is selected
- Check variable names match exactly (case-sensitive)
- Verify variables are set in the correct scope

## Advanced Usage

### Custom Scripts
Add custom logic in the **Pre-request Script** or **Tests** tabs:

```javascript
// Pre-request Script - Generate dynamic data
pm.collectionVariables.set("timestamp", Date.now());

// Tests - Custom validation
pm.test("Email format is valid", function () {
    const jsonData = pm.response.json();
    pm.expect(jsonData.email).to.match(/^[^\s@]+@[^\s@]+\.[^\s@]+$/);
});
```

### Integration with CI/CD
Run collection from command line using Newman:

```bash
# Install Newman
npm install -g newman

# Run collection
newman run UserService.postman_collection.json \
  -e UserService.postman_environment.json \
  --reporters cli,json \
  --reporter-json-export results.json
```

## Support

For issues with the API itself, check:
- API logs in Docker container
- Swagger documentation at `http://localhost:8080/swagger`
- README.md for setup instructions

For Postman-specific issues:
- [Postman Documentation](https://learning.postman.com/)
- [Postman Community](https://community.postman.com/)

