using FluentAssertions;
using UserService.Models;
using Xunit;

namespace UserService.UnitTests;

public class UserModelTests
{
    [Fact]
    public void User_ShouldHaveValidProperties()
    {
        // Arrange & Act
        var user = new User
        {
            Id = 1,
            Name = "John Doe",
            Email = "john.doe@example.com",
            Address = "123 Main St"
        };

        // Assert
        user.Id.Should().Be(1);
        user.Name.Should().Be("John Doe");
        user.Email.Should().Be("john.doe@example.com");
        user.Address.Should().Be("123 Main St");
    }

    [Fact]
    public void User_ShouldInitializeWithEmptyStrings()
    {
        // Arrange & Act
        var user = new User();

        // Assert
        user.Id.Should().Be(0);
        user.Name.Should().Be(string.Empty);
        user.Email.Should().Be(string.Empty);
        user.Address.Should().Be(string.Empty);
    }
}
