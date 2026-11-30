<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>{{$title}}</title>
    <link rel="stylesheet" href="{{ asset('asset/style.css') }}">
</head>
<body>
    <main class="student-page">
        <div class="page-heading">
            <h1>Student List</h1>
            <a class="new-student" href="{{ route('studentnew') }}">New student</a>
        </div>

        <div class="table-wrapper">
            <table class="student-table">
                <thead>
                    <tr>
                        <th scope="col">ID</th>
                        <th scope="col">Name</th>
                        <th scope="col">Email</th>
                        <th scope="col">Gender</th>
                        <th scope="col">Actions</th>
                    </tr>
                </thead>
                <tbody>
                    @foreach($students as $student)
                        <tr>
                            <td>{{ $student->id }}</td>
                            <td class="student-name">{{ $student->name }}</td>
                            <td>{{ $student->email }}</td>
                            <td>{{ $student->gender }}</td>
                            <td>
                                <a href="{{route('student.edit', $student->id)}}" >Edit</a>
                                
                                <form method="post" action="{{ route('student.delete', $student->id) }}">

                                    @csrf
                                    <button type="submit">Delete</button>
                                </form>
                              
                            </td>
                        </tr>
                    
                    @endforeach
                </tbody>
            </table>
        </div>
    </main>
</body>
</html>