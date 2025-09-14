# Testing Guide for User Service

This document provides comprehensive information about testing the User Service API, including unit tests, integration tests, and testing strategies.

## 📋 Test Overview

The User Service includes comprehensive test coverage with:

- **Unit Tests**: Test individual components in isolation
- **Integration Tests**: Test the complete API endpoints with real HTTP requests
- **Model Validation Tests**: Test data validation and business rules
- **Test Coverage**: Aims for >90% code coverage

## 🏗️ Test Architecture

### Test Projects

1. **UserService.UnitTests**
   - Tests controllers, models, and business logic in isolation
   - Uses mocked dependencies
   - Fast execution
   - Framework: xUnit, Moq, FluentAssertions

2. **UserService.IntegrationTests**
   - Tests complete API workflows
   - Uses in-memory database
   - Real HTTP requests via TestServer
   - Framework: xUnit, ASP.NET Core Testing, FluentAssertions

### Test Dependencies

```xml
<PackageReference Include="xunit" Version="2.9.2" />
<PackageReference Include="xunit.runner.visualstudio" Version="2.8.2" />
<PackageReference Include="Microsoft.NET.Test.Sdk" Version="17.12.0" />
<PackageReference Include="FluentAssertions" Version="8.6.0" />
<PackageReference Include="Moq" Version="4.20.72" />
<PackageReference Include="Microsoft.EntityFrameworkCore.InMemory" Version="9.0.9" />
<PackageReference Include="Microsoft.AspNetCore.Mvc.Testing" Version="9.0.9" />
```

## 🚀 Running Tests

### Option 1: Using the Test Runner Script

```bash
# Run all tests with detailed output
./run-tests.sh
```

### Option 2: Using .NET CLI

```bash
# Run all tests
dotnet test

# Run only unit tests
cd UserService.UnitTests
dotnet test

# Run only integration tests
cd UserService.IntegrationTests
dotnet test

# Run tests with coverage
dotnet test --collect:"XPlat Code Coverage"

# Run tests with detailed output
dotnet test --verbosity detailed
```

### Option 3: Using Visual Studio / VS Code

- Open the solution in your IDE
- Use the Test Explorer to run individual tests or test suites
- Set breakpoints for debugging tests

## 📊 Test Coverage

### Unit Tests Coverage

#### UsersController Tests
- ✅ GetUsers - empty list scenario
- ✅ GetUsers - with existing users
- ✅ GetUser - existing user
- ✅ GetUser - non-existent user (404)
- ✅ CreateUser - valid user creation
- ✅ CreateUser - duplicate email conflict
- ✅ CreateUser - invalid model validation
- ✅ UpdateUser - successful update
- ✅ UpdateUser - ID mismatch
- ✅ UpdateUser - non-existent user
- ✅ UpdateUser - duplicate email conflict
- ✅ DeleteUser - successful deletion
- ✅ DeleteUser - non-existent user
- ✅ Error handling - database exceptions

#### User Model Tests
- ✅ Valid data validation
- ✅ Required field validation (Name, Email, Address)
- ✅ Email format validation
- ✅ String length validation
- ✅ Multiple validation errors
- ✅ Valid email format variations
- ✅ Invalid email format variations
- ✅ Default property values
- ✅ Property assignment

### Integration Tests Coverage

#### API Endpoint Tests
- ✅ GET /api/users - empty response
- ✅ GET /api/users - with data
- ✅ GET /api/users/{id} - existing user
- ✅ GET /api/users/{id} - non-existent user
- ✅ POST /api/users - valid creation
- ✅ POST /api/users - validation errors
- ✅ POST /api/users - duplicate email
- ✅ PUT /api/users/{id} - successful update
- ✅ PUT /api/users/{id} - validation errors
- ✅ PUT /api/users/{id} - non-existent user
- ✅ DELETE /api/users/{id} - successful deletion
- ✅ DELETE /api/users/{id} - non-existent user

#### End-to-End Workflow Tests
- ✅ Complete CRUD workflow
- ✅ Multiple users concurrent operations
- ✅ Content-Type validation
- ✅ HTTP headers verification

## 🛠️ Test Utilities

### TestUtilities Class

Located in `UserService.UnitTests/TestUtilities.cs`, provides helper methods:

```csharp
// Create in-memory database context
var context = TestUtilities.CreateInMemoryContext();

// Create test users
var user = TestUtilities.CreateTestUser();
var users = TestUtilities.CreateTestUsers(5);

// Seed database
await TestUtilities.SeedUsersAsync(context, user1, user2);

// Clear database
await TestUtilities.ClearUsersAsync(context);

// Create invalid user for validation testing
var invalidUser = TestUtilities.CreateInvalidUser();
```

### CustomWebApplicationFactory

Located in `UserService.IntegrationTests/CustomWebApplicationFactory.cs`:

- Configures in-memory database for integration tests
- Provides database seeding and cleanup methods
- Isolates tests from each other

## 🧪 Test Patterns and Best Practices

### Unit Test Patterns

```csharp
[Fact]
public async Task MethodName_Scenario_ExpectedResult()
{
    // Arrange
    var testData = CreateTestData();
    var mockService = new Mock<IService>();
    
    // Act
    var result = await controller.Method(testData);
    
    // Assert
    result.Should().BeOfType<OkObjectResult>();
    // Additional assertions...
}
```

### Integration Test Patterns

```csharp
[Fact]
public async Task ApiEndpoint_Scenario_ExpectedResult()
{
    // Arrange
    _factory.CleanDatabase();
    _factory.SeedTestData(context => {
        context.Users.Add(testUser);
    });
    
    // Act
    var response = await _client.GetAsync("/api/users");
    
    // Assert
    response.StatusCode.Should().Be(HttpStatusCode.OK);
    var users = await response.Content.ReadFromJsonAsync<List<User>>();
    users.Should().HaveCount(1);
}
```

### Assertion Patterns

Using FluentAssertions for readable test assertions:

```csharp
// Object assertions
result.Should().NotBeNull();
user.Name.Should().Be("Expected Name");

// Collection assertions
users.Should().HaveCount(2);
users.Should().Contain(u => u.Email == "test@example.com");

// Exception assertions
action.Should().Throw<ArgumentException>()
    .WithMessage("Expected error message");

// HTTP response assertions
response.StatusCode.Should().Be(HttpStatusCode.Created);
response.Headers.Location.Should().NotBeNull();
```

## 🔧 Test Configuration

### Test Database

Integration tests use an in-memory database that:
- Is created fresh for each test class
- Can be seeded with test data
- Is automatically cleaned between tests
- Doesn't require external database setup

### Test Environment

Tests run in the "Testing" environment with:
- Reduced logging verbosity
- In-memory database configuration
- Isolated test data

## 📈 Test Metrics and Reporting

### Coverage Reports

Generate code coverage reports:

```bash
# Generate coverage report
dotnet test --collect:"XPlat Code Coverage"

# Generate HTML report (requires reportgenerator tool)
dotnet tool install -g dotnet-reportgenerator-globaltool
reportgenerator -reports:"**/coverage.cobertura.xml" -targetdir:"coveragereport" -reporttypes:Html
```

### Test Results

Test results include:
- Pass/fail status for each test
- Execution time
- Code coverage percentage
- Detailed error messages for failures

## 🐛 Debugging Tests

### Common Issues

1. **Database State Issues**
   - Ensure database is cleaned between tests
   - Use unique test data to avoid conflicts

2. **Async/Await Issues**
   - Always await async operations in tests
   - Use `ConfigureAwait(false)` when appropriate

3. **Mock Setup Issues**
   - Verify mock setups match actual method calls
   - Use `Verify()` to ensure mocks were called

### Debugging Tips

```csharp
// Add debug output in tests
_output.WriteLine($"Test data: {JsonSerializer.Serialize(testData)}");

// Use debugger breakpoints
System.Diagnostics.Debugger.Break();

// Verify mock interactions
mockService.Verify(x => x.Method(It.IsAny<Parameter>()), Times.Once);
```

## 🔄 Continuous Integration

### Test Pipeline

For CI/CD integration:

```yaml
# Example GitHub Actions workflow
- name: Run Tests
  run: |
    dotnet test --configuration Release --logger trx --collect:"XPlat Code Coverage"
    
- name: Publish Test Results
  uses: dorny/test-reporter@v1
  if: success() || failure()
  with:
    name: .NET Tests
    path: "**/*.trx"
    reporter: dotnet-trx
```

### Quality Gates

Recommended quality gates:
- ✅ All tests must pass
- ✅ Code coverage > 90%
- ✅ No critical security vulnerabilities
- ✅ Performance tests within acceptable limits

## 📚 Additional Resources

- [xUnit Documentation](https://xunit.net/)
- [FluentAssertions Documentation](https://fluentassertions.com/)
- [Moq Documentation](https://github.com/moq/moq4)
- [ASP.NET Core Testing](https://docs.microsoft.com/en-us/aspnet/core/test/)
- [Entity Framework Testing](https://docs.microsoft.com/en-us/ef/core/testing/)

## 🎯 Test Strategy Summary

The User Service testing strategy focuses on:

1. **Comprehensive Coverage**: Testing all critical paths and edge cases
2. **Fast Feedback**: Unit tests run quickly for rapid development cycles
3. **Realistic Testing**: Integration tests use real HTTP requests and database operations
4. **Maintainable Tests**: Clear, readable test code with good organization
5. **Automated Validation**: Tests run automatically in CI/CD pipelines

This testing approach ensures the User Service is reliable, maintainable, and ready for production deployment.

