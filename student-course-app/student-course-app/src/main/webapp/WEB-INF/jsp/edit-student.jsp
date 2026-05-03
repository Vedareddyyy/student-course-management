<%@ taglib prefix="c" uri="jakarta.tags.core" %>
    <!DOCTYPE html>
    <html>

    <head>
        <title>Edit Student</title>
        <style>
            body {
                font-family: Arial;
                margin: 40px;
                background: #f5f5f5;
            }

            form {
                width: 400px;
                background: white;
                padding: 25px;
                border-radius: 10px;
            }

            input,
            select {
                width: 100%;
                padding: 10px;
                margin: 10px 0;
            }

            button {
                background: #2196F3;
                color: white;
                border: none;
                padding: 10px 20px;
                cursor: pointer;
            }
        </style>
    </head>

    <body>

        <h1>Edit Student</h1>

        <form action="/update" method="post">
            <input type="hidden" name="id" value="${student.id}">

            <input type="text" name="studentName" value="${student.studentName}" required>
            <input type="email" name="email" value="${student.email}" required>
            <input type="number" name="age" value="${student.age}" required>

            <select name="course.id">
                <c:forEach var="course" items="${courses}">
                    <option value="${course.id}">
                        ${course.courseName}
                    </option>
                </c:forEach>
            </select>

            <button type="submit">Update Student</button>
        </form>

    </body>

    </html>