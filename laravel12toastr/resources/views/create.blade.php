<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://cdnjs.cloudflare.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/toastr.js/2.1.4/toastr.min.js"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/toastr.js/2.1.4/toastr.css" />
</head>
<body>
    <h3>Add New Student</h3>
    <form action="{{route('student.store')}}" method="post">
        @csrf
            <label>Name:</label>
         <input type="text" name="name" placeholder="Enter name"><br><br>
            <label>Email:</label>
         <input type="email" name="email" placeholder="Enter email"><br><br>
            <label>Phone:</label>
         <input type="text" name="phone" placeholder="Enter phone"><br><br>
            
            <input type="submit" name="submit" value="SAVE">
          
                
           
            
    </form>
  @include("notifications")
           
</body>
</html>