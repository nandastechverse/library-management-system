<html>
<head>
    <title>Add Book</title>

    <style>
        body {
            font-family: Arial;
            background: linear-gradient(to right, #74ebd5, #acb6e5);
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
            background: #3498db;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 5px;
        }

        button:hover {
            background: #2980b9;
        }
    </style>
</head>

<body>

<h2>Add Book</h2>

<form action="/save" method="post">
    <input type="text" name="title" placeholder="Enter Book Title"><br>

    <input type="text" name="price" placeholder="Enter Price"><br>

    <input type="text" name="author.name" placeholder="Enter Author Name"><br>

    <button type="submit">Save Book</button>
</form>

</body>
</html>