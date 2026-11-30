<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Student</title>
    <link rel="stylesheet" href="{{ asset('asset/style.css') }}">
</head>
<body>
    <main class="form-page">
        <form class="student-form" action="{{ route('student.update', $data->id) }}" method="post">
            @csrf

            <h1>Edit Student</h1>

            <div class="form-field">
                <label for="name">Name</label>
                <input type="text" id="name" name="name" value="{{ $data->name }}" placeholder="Enter your name" required>
            </div>

            <div class="form-field">
                <label for="email">Email</label>
                <input type="email" id="email" name="email" value="{{ $data->email }}" placeholder="Enter your email" required>
            </div>

            <fieldset class="form-field">
                <legend>Gender</legend>
                <label class="gender-option">
                    <input type="radio" name="gender" value="Male" {{ $data->gender === 'Male' ? 'checked' : '' }} required>
                    Male
                </label>
                <label class="gender-option">
                    <input type="radio" name="gender" value="Female" {{ $data->gender === 'Female' ? 'checked' : '' }} required>
                    Female
                </label>
            </fieldset>

            <button type="submit" name="submit">Update</button>
        </form>
    </main>
</body>
</html>