<%@ taglib prefix="c" uri="jakarta.tags.core" %>
    <!DOCTYPE html>
    <html>

    <head>
        <title>Join Details</title>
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
                background: #333;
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

        <h1>Student Course Join Details</h1>

        <a href="/">Back to Home</a>

        <br><br>

        <table>
            <tr>
                <th>Student Name</th>
                <th>Email</th>
                <th>Age</th>
                <th>Course Name</th>
            </tr>

            <c:forEach var="detail" items="${details}">
                <tr>
                    <td>${detail[0]}</td>
                    <td>${detail[1]}</td>
                    <td>${detail[2]}</td>
                    <td>${detail[3]}</td>
                </tr>
            </c:forEach>

        </table>

    </body>

    </html>