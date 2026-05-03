<%@ taglib prefix="c" uri="jakarta.tags.core" %>
    <!DOCTYPE html>
    <html>

    <head>
        <title>Students</title>
        <style>
            body {
                font-family: Arial;
                margin: 40px;
                background: #f5f5f5;
            }

            table {
                width: 100%;
                border-collapse: collapse;
                background: white;
            }

            th,
            td {
                border: 1px solid #ddd;
                padding: 12px;
                text-align: left;
            }

            th {
                background: #4CAF50;
                color: white;
            }

            a {
                text-decoration: none;
                padding: 8px 12px;
                background: #4CAF50;
                color: white;
                border-radius: 5px;
            }
        </style>
    </head>

    <body>

        <h1>Student List</h1>

        <br>
        <a href="/add">Add Student</a>
        <a href="/join">Join Details</a>

        <br><br>

        <table>
            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Email</th>
                <th>Age</th>
                <th>Course</th>
                <th>Action</th>
            </tr>

            <c:forEach var="student" items="${students}">
                <tr>
                    <td>${student.id}</td>
                    <td>${student.studentName}</td>
                    <td>${student.email}</td>
                    <td>${student.age}</td>
                    <td>${student.course.courseName}</td>
                    <td>
                        <a href="/edit/${student.id}">Edit</a>
                    </td>
                </tr>
            </c:forEach>

        </table>

    </body>

    </html>