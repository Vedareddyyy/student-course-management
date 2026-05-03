package com.shobhith.student_course_app.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import com.shobhith.student_course_app.entity.Student;

public interface StudentRepository extends JpaRepository<Student, Long> {

    @Query("SELECT s.studentName, s.email, s.age, c.courseName FROM Student s INNER JOIN s.course c")
    List<Object[]> getStudentCourseDetails();
}
