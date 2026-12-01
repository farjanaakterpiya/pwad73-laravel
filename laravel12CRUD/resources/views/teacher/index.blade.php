<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>{{$title}}</title>
</head>
<body>
    <h1>Teacher list</h1>
    <table border="1">
        <tr>
            <td scope="col">ID</td>
            <td scope="col">Name</td>
            <td scope="col">Email</td>
            <td scope="col">Phone</td>
            <td scope="col">Subject</td>
            <td scope="col">Actions</td>
        </tr>
        @foreach($teachers as $teacher)
        <tr>
            <td>{{ $teacher->id }}</td>
            <td class="teacher-name">{{ $teacher->name }}</td>
            <td>{{ $teacher->email }}</td>
            <td>{{ $teacher->phone }}</td>
            <td>{{ $teacher->subject }}</td>

            <a href="{{route('teacher.edit', $teacher->id)}}" >Edit</a>
                                
                 <form method="post" action="{{ route('teacher.delete', $teacher->id) }}">

                 @csrf
                <button type="submit">Delete</button>
        </tr>
         @endforeach

        
    </table>

</body>
</html>