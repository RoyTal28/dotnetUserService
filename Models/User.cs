using System.ComponentModel.DataAnnotations;

namespace UserService.Models;

/// <summary>
/// Represents a user in the system
/// </summary>
public class User
{
    /// <summary>
    /// Unique identifier for the user
    /// </summary>
    /// <example>1</example>
    public int Id { get; set; }
    
    /// <summary>
    /// Full name of the user
    /// </summary>
    /// <example>John Doe</example>
    [Required]
    [StringLength(100)]
    public string Name { get; set; } = string.Empty;
    
    /// <summary>
    /// Physical address of the user
    /// </summary>
    /// <example>123 Main Street, Anytown, USA 12345</example>
    [Required]
    [StringLength(200)]
    public string Address { get; set; } = string.Empty;
    
    /// <summary>
    /// Email address of the user (must be unique)
    /// </summary>
    /// <example>john.doe@example.com</example>
    [Required]
    [EmailAddress]
    [StringLength(100)]
    public string Email { get; set; } = string.Empty;
}
