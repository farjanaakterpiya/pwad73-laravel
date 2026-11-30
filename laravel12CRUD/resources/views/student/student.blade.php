<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Form</title>
</head>
<body>
    <h3>Student Registration Form</h3>
    <form action="" class="">
        @csrf
        <label >Name</label>
        <input type="text" name="name"  placeholder="Enter your name"><br>
        <label >Email</label>
        <input type="email" name="email" placeholder="Enter your email"><br>
        <label >Phone</label>
        <input type="text" name="phone" placeholder="Enter your phone"><br>
        <label >Address</label>
        <textarea name="address"></textarea><br>
        <label >Submit</label>
        <input type="submit" name="submit" value="SUBMIT">
    </form>
    
</body>
</html>