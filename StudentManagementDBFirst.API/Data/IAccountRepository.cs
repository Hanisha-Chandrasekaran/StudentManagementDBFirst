using StudentManagementDBFirst.API.Models;

namespace StudentManagementDBFirst.API.Data
{
    public interface IAccountRepository
    {
        bool EmailExists(string email);
        Account? GetByEmail(string email);
        Account Add(Account account);
    }
}
