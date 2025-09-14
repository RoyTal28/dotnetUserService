# User Service API

A .NET 9 Web API service for managing users with PostgreSQL database integration and Docker containerization.

## Features

- **CRUD Operations**: Create, Read, Update, Delete users
- **PostgreSQL Integration**: Entity Framework Core with PostgreSQL
- **Docker Support**: Containerized application with docker-compose
- **API Documentation**: Swagger/OpenAPI integration
- **Data Validation**: Model validation with data annotations
- **Error Handling**: Comprehensive error handling and logging

## User Model

The User entity contains the following properties:
- `Id` (int): Auto-generated primary key
- `Name` (string): User's full name (required, max 100 chars)
- `Address` (string): User's address (required, max 200 chars)
- `Email` (string): User's email address (required, unique, max 100 chars)

## API Endpoints

### Users Controller (`/api/users`)

- `GET /api/users` - Get all users
- `GET /api/users/{id}` - Get user by ID
- `POST /api/users` - Create a new user
- `PUT /api/users/{id}` - Update an existing user
- `DELETE /api/users/{id}` - Delete a user

## Getting Started

### Prerequisites

- .NET 9 SDK
- Docker and Docker Compose

### Running with Docker Compose

1. Clone the repository
2. Navigate to the project directory
3. Run the application:

```bash
docker-compose up --build
```

This will start:
- PostgreSQL database on port 5432
- User Service API on port 8080

### API Documentation

Once running, access the Swagger UI at:
- http://localhost:8080/swagger

### Postman Collection

A comprehensive Postman collection is included with the project:

- **Collection**: `UserService.postman_collection.json`
- **Local Environment**: `UserService.postman_environment.json`
- **Production Environment**: `UserService.postman_environment_production.json`

#### Import Instructions:
1. Open Postman
2. Click "Import" button
3. Select the collection file: `UserService.postman_collection.json`
4. Import the environment file: `UserService.postman_environment.json`
5. Select the "User Service - Local Development" environment

#### Collection Features:
- **Complete CRUD Operations**: All user management endpoints
- **Automated Tests**: Built-in test scripts for each request
- **Error Scenarios**: Tests for validation and error handling
- **Dynamic Variables**: Automatic user ID management between requests
- **Random Data Generation**: Bulk testing with random user data
- **Environment Support**: Separate configurations for local and production

### Example API Usage

#### Create a User
```bash
curl -X POST http://localhost:8080/api/users \
  -H "Content-Type: application/json" \
  -d '{
    "name": "John Doe",
    "address": "123 Main St, City, State",
    "email": "john.doe@example.com"
  }'
```

#### Get All Users
```bash
curl http://localhost:8080/api/users
```

#### Get User by ID
```bash
curl http://localhost:8080/api/users/1
```

#### Update a User
```bash
curl -X PUT http://localhost:8080/api/users/1 \
  -H "Content-Type: application/json" \
  -d '{
    "id": 1,
    "name": "John Smith",
    "address": "456 Oak Ave, City, State",
    "email": "john.smith@example.com"
  }'
```

#### Delete a User
```bash
curl -X DELETE http://localhost:8080/api/users/1
```

## Development

### Running Locally

1. Ensure PostgreSQL is running locally or update the connection string
2. Run the application:

```bash
dotnet run
```

### Database Migrations

The application uses `EnsureCreated()` for simplicity. For production, consider using EF Core migrations:

```bash
dotnet ef migrations add InitialCreate
dotnet ef database update
```

## Configuration

### Connection String

The application uses the following connection string format:
```
Host=postgres;Database=userservice;Username=postgres;Password=postgres
```

Update `appsettings.json` or environment variables as needed.

### Environment Variables

- `ASPNETCORE_ENVIRONMENT`: Set to `Development` or `Production`
- `ConnectionStrings__DefaultConnection`: Database connection string

## Health Checks

The Docker container includes a health check endpoint that verifies the API is responding.

## Architecture

- **Controllers**: Handle HTTP requests and responses
- **Models**: Define data entities and validation rules
- **Data**: Entity Framework DbContext and database configuration
- **Dependency Injection**: Services configured in Program.cs
- **Logging**: Built-in ASP.NET Core logging
