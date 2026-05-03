INSERT INTO course (id, course_name, instructor)
VALUES (1, 'Java Programming', 'Prof. Smith'),
    (2, 'Database Systems', 'Prof. Johnson'),
    (3, 'Web Development', 'Prof. Brown'),
    (4, 'Python Programming', 'Prof. Davis'),
    (5, 'Software Engineering', 'Prof. Miller');
INSERT INTO student (id, student_name, email, age, course_id)
VALUES (1, 'Harini Reddy', 'harini@example.com', 21, 1),
    (2, 'Riya Sharma', 'riya@example.com', 20, 2),
    (3, 'Alex John', 'alex@example.com', 22, 3),
    (4, 'Priya Patel', 'priya@example.com', 21, 4),
    (5, 'Sam Wilson', 'sam@example.com', 23, 5);
ALTER TABLE student
ALTER COLUMN id RESTART WITH 6;
ALTER TABLE course
ALTER COLUMN id RESTART WITH 6;