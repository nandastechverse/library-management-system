<html>
<head>
    <title>Update Book</title>

    <style>
        body {
            font-family: Arial;
            background: linear-gradient(to right, #ffecd2, #fcb69f);
            text-align: center;
            padding-top: 50px;
        }

        form {
            background: white;
            width: 400px;
            margin: auto;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0px 4px 15px rgba(0,0,0,0.2);
        }

        input {
            width: 80%;
            padding: 10px;
            margin: 10px;
        }

        button {
            background: #e74c3c;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 5px;
        }

        button:hover {
            background: #c0392b;
        }
    </style>
</head>

<body>

<h2>Update Book</h2>

<form action="/update" method="post">

    <input type="hidden" name="id" value="${book.id}">

    <input type="text" name="title" value="${book.title}">
    <br>

    <input type="text" name="price" value="${book.price}">
    <br>

    <input type="text" name="author.name" value="${book.author.name}">
    <br>

    <button type="submit">Update Book</button>

</form>

</body>
</html>