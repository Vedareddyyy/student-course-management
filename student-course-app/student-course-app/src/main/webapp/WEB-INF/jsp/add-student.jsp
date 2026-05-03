<%@ taglib prefix="c" uri="jakarta.tags.core" %>
    <!DOCTYPE html>
    <html>

    <head>
        <title>Add Student</title>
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
                background: #4CAF50;
                color: white;
                border: none;
                padding: 10px 20px;
                cursor: pointer;
            }

            .error {
                color: red;
            }
        </style>
    </head>

    <body>

        <h1>Add Student</h1>

        <p class="error">${error}</p>

        <form action="/save" method="post">
            <input type="text" name="studentName" placeholder="Student Name" required>
            <input type="email" name="email" placeholder="Email" required>
            <input type="number" name="age" placeholder="Age" required>

            <select name="course.id">
                <c:forEach var="course" items="${courses}">
                    <option value="${course.id}">
                        ${course.courseName}
                    </option>
                </c:forEach>
            </select>

            <button type="submit">Save Student</button>
        </form>

    </body>

    </html>