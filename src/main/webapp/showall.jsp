<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Registered Students</title>
    <style>
        body {
            background-color: #e6e6e6;
            font-family: Arial, sans-serif;
            text-align: center;
        }
        table {
            margin: auto;
            margin-top: 50px;
            border-collapse: collapse;
        }
        th, td {
            padding: 10px 40px;
        }
        th {
            font-weight: bold;
        }
    </style>
</head>
<body>

<h2>Registered Students</h2>

<table>
    <tr>
        <th>Name</th>
        <th>Email</th>
        <th>Year</th>
    </tr>

    <%
        List<String[]> students = (List<String[]>) request.getAttribute("students");
        if (students != null) {
            for (String[] s : students) {
    %>
    <tr>
        <td><%= s[0] %></td>
        <td><%= s[1] %></td>
        <td><%= s[2] %></td>
    </tr>
    <%      }
        }
    %>
</table>

</body>
</html>