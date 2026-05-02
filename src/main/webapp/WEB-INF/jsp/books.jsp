<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<html>
<head>
    <title>Books List</title>
    <style>
        body {
            font-family: Arial;
            background: linear-gradient(to right, #dfe9f3, #ffffff);
            text-align: center;
            margin: 0;
            padding: 20px;
        }

        h2 {
            color: #2c3e50;
        }

        table {
            margin: auto;
            width: 80%;
            border-collapse: collapse;
            background: white;
            box-shadow: 0px 4px 10px rgba(0,0,0,0.2);
        }

        th {
            background-color: #3498db;
            color: white;
            padding: 12px;
        }

        td {
            padding: 10px;
        }

        tr:nth-child(even) {
            background-color: #f2f2f2;
        }

        a {
            text-decoration: none;
            padding: 8px 15px;
            background: #2ecc71;
            color: white;
            border-radius: 5px;
        }

        a:hover {
            background: #27ae60;
        }

        .add-btn {
            display: inline-block;
            margin-top: 20px;
            background: #e67e22;
        }

        .add-btn:hover {
            background: #d35400;
        }
    </style>
</head>

<body>

<h2>Library Management System</h2>

<table>
    <tr>
        <th>ID</th>
        <th>Title</th>
        <th>Price</th>
        <th>Author</th>
        <th>Action</th>
    </tr>

    <c:forEach var="b" items="${books}">
        <tr>
            <td>${b.id}</td>
            <td>${b.title}</td>
            <td>${b.price}</td>
            <td>${b.author.name}</td>
            <td>
                <a href="/edit/${b.id}">Edit</a>
            </td>
        </tr>
    </c:forEach>

</table>

<br>
<a href="/add" class="add-btn">Add New Book</a>

</body>
</html>