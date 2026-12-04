using StudentManagementDBFirst.API.Models;

namespace StudentManagementDBFirst.API.Data
{
    public interface IStudentRepository
    {
        List<Student> GetAll();
        Student? GetById(int id);
        Student Add(Student student);
        bool Update(Student student);
        bool Delete(int id);
    }
}
