using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;
using Microsoft.EntityFrameworkCore;

namespace StudentManagementDBFirst.API.Models;

[Index("Email", Name = "UQ_Accounts_Email", IsUnique = true)]
public partial class Account
{
    [Key]
    public int AccountId { get; set; }

    [StringLength(100)]
    public string Name { get; set; } = null!;

    public DateTime DateOfBirth { get; set; }

    [StringLength(20)]
    public string Designation { get; set; } = null!;

    [StringLength(150)]
    public string Email { get; set; } = null!;

    [StringLength(500)]
    public string PasswordHash { get; set; } = null!;
}
