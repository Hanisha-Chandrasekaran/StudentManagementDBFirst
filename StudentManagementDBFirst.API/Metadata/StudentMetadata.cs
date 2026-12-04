using System.ComponentModel.DataAnnotations;
using Microsoft.AspNetCore.Mvc;

namespace StudentManagementDBFirst.API.Models;

/// <summary>
/// DB First: scaffolded classes are overwritten when you re-scaffold, so extra Data Annotations
/// are added here through a partial class + metadata class instead of editing Student.cs.
/// </summary>
[ModelMetadataType(typeof(StudentMetadata))]
public partial class Student
{
}

public class StudentMetadata
{
    [Required(ErrorMessage = "Name is required.")]
    public string Name { get; set; } = null!;

    [Range(1, 120, ErrorMessage = "Age must be between 1 and 120.")]
    public int Age { get; set; }

    [Required, EmailAddress(ErrorMessage = "Enter a valid email address.")]
    public string Email { get; set; } = null!;

    [Required(ErrorMessage = "Course is required.")]
    public string Course { get; set; } = null!;
}
