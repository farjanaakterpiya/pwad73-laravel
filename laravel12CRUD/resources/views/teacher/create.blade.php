<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
</head>
<body>
    <h3>Add New Teacher</h3>
    <form action="{{route('teacher.store')}}" method="post">
        @csrf
            <label>Name:</label>
         <input type="text" name="name" placeholder="Enter name"><br><br>
            <label>Email:</label>
         <input type="email" name="email" placeholder="Enter email"><br><br>
            <label>Phone:</label>
         <input type="text" name="phone" placeholder="Enter phone"><br><br>
            <label>Subject:</label>
         <input type="text" name="subject" placeholder="Enter subject"><br><br>
            <input type="submit" name="submit" value="SAVE">
    </form>
</body>
</html>