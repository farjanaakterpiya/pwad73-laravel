<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>{{$title}}</title>
</head>
<body>
    <h1>Student list</h1>
    <table border="1">
        <tr>
            <td scope="col">ID</td>
            <td scope="col">Name</td>
            <td scope="col">Email</td>
            <td scope="col">Phone</td>
            <td scope="col">Actions</td>
        </tr>
        @foreach($student as $student)
        <tr>
            <td>{{ $student->id }}</td>
            <td class="student-name">{{ $student->name }}</td>
            <td>{{ $student->email }}</td>
            <td>{{ $student->phone }}</td>
            

            <a href="{{route('student.edit', $student->id)}}" >Edit</a>
                                
                 <form method="post" action="{{ route('student.delete', $teacher->id) }}">

                 @csrf
                <button type="submit">Delete</button>
        </tr>
         @endforeach

        
    </table>

</body>
</html>