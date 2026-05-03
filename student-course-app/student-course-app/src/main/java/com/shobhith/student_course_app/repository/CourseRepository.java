package com.shobhith.student_course_app.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.shobhith.student_course_app.entity.Course;

public interface CourseRepository extends JpaRepository<Course, Long> {
}
