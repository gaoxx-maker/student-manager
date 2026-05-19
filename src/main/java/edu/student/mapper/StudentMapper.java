package edu.student.mapper;

import edu.student.entity.Student;
import java.util.List;

public interface StudentMapper {
    List<Student> selectAll();
    List<Student> selectByKeyword(String keyword);
    Student selectById(Integer id);
    int insert(Student student);
    int update(Student student);
    int delete(Integer id);
}
