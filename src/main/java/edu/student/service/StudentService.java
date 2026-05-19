package edu.student.service;

import edu.student.entity.Student;
import java.util.List;

public interface StudentService {
    List<Student> getAll();
    List<Student> search(String keyword);
    Student getById(Integer id);
    void add(Student student);
    void edit(Student student);
    void delete(Integer id);
}
