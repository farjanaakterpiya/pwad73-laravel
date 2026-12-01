<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
</head>
<body>
    <h3>Edit Teacher</h3>
    <form class="teacher-form" action="{{ route('teacher.update', $data->id) }}" method="post">
        @csrf
            <label>Name:</label>
         <input type="text" name="name" value="{{ $data->name }}" placeholder="Enter name"><br><br>
            <label>Email:</label>
         <input type="email" name="email" value="{{ $data->email}}" placeholder="Enter email"><br><br>
            <label>Phone:</label>
         <input type="text" name="phone" value="{{ $data->phone }}" placeholder="Enter phone"><br><br>
            <label>Subject:</label>
         <input type="text" name="subject" value="{{ $data->subject }}" placeholder="Enter subject"><br><br>
            <input type="submit" name="submit" value="SAVE">
    </form>
</body>
</html>