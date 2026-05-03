package com.shobhith.student_course_app.service;

import java.util.List;

import org.springframework.stereotype.Service;

import com.shobhith.student_course_app.entity.Student;
import com.shobhith.student_course_app.repository.StudentRepository;

@Service
public class StudentService {

    private final StudentRepository studentRepository;

    public StudentService(StudentRepository studentRepository) {
        this.studentRepository = studentRepository;
    }

    public void saveStudent(Student student) {
        studentRepository.save(student);
    }

    public List<Student> getAllStudents() {
        return studentRepository.findAll();
    }

    public Student getStudentById(Long id) {
        return studentRepository.findById(id).orElse(null);
    }

    public List<Object[]> getStudentCourseDetails() {
        return studentRepository.getStudentCourseDetails();
    }
}
