using FluentAssertions;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.Logging;
using Moq;
using UserService.Controllers;
using UserService.Data;
using UserService.Models;

namespace UserService.UnitTests;

public class UsersControllerTests
{
    private readonly Mock<ILogger<UsersController>> _mockLogger;
    private readonly UserDbContext _context;
    private readonly UsersController _controller;

    public UsersControllerTests()
    {
        _mockLogger = new Mock<ILogger<UsersController>>();
        
        var options = new DbContextOptionsBuilder<UserDbContext>()
            .UseInMemoryDatabase(databaseName: Guid.NewGuid().ToString())
            .Options;
        
        _context = new UserDbContext(options);
        _controller = new UsersController(_context, _mockLogger.Object);
    }

    [Fact]
    public async Task GetUsers_ShouldReturnEmptyList_WhenNoUsers()
    {
        // Act
        var result = await _controller.GetUsers();

        // Assert
        var okResult = result.Result.Should().BeOfType<OkObjectResult>().Subject;
        var users = okResult.Value.Should().BeAssignableToType<List<User>>().Subject;
        users.Should().BeEmpty();
    }

    [Fact]
    public async Task GetUsers_ShouldReturnUsers_WhenUsersExist()
    {
        // Arrange
        var user = new User
        {
            Name = "Test User",
            Email = "test@example.com",
            Address = "123 Test St"
        };
        _context.Users.Add(user);
        await _context.SaveChangesAsync();

        // Act
        var result = await _controller.GetUsers();

        // Assert
        var okResult = result.Result.Should().BeOfType<OkObjectResult>().Subject;
        var users = okResult.Value.Should().BeAssignableToType<List<User>>().Subject;
        users.Should().HaveCount(1);
        users.First().Name.Should().Be("Test User");
    }

    [Fact]
    public async Task GetUser_ShouldReturnNotFound_WhenUserDoesNotExist()
    {
        // Act
        var result = await _controller.GetUser(999);

        // Assert
        result.Result.Should().BeOfType<NotFoundObjectResult>();
    }

    [Fact]
    public async Task CreateUser_ShouldReturnCreatedResult_WhenValidUser()
    {
        // Arrange
        var user = new User
        {
            Name = "New User",
            Email = "new@example.com",
            Address = "456 New St"
        };

        // Act
        var result = await _controller.CreateUser(user);

        // Assert
        var createdResult = result.Result.Should().BeOfType<CreatedAtActionResult>().Subject;
        var createdUser = createdResult.Value.Should().BeOfType<User>().Subject;
        createdUser.Name.Should().Be("New User");
        createdUser.Id.Should().BeGreaterThan(0);
    }

    public void Dispose()
    {
        _context.Dispose();
    }
}
