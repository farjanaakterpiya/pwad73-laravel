<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Registration</title>
    <link rel="stylesheet" href="{{ asset('asset/style.css') }}">
</head>
<body>
    <main class="form-page">
        <form class="student-form" action="{{ route('student.store') }}" method="post">
            @csrf

            <h1>Student Registration</h1>

            <div class="form-field">
                <label for="name">Name</label>
                <input type="text" id="name" name="name" placeholder="Enter your name" required>
            </div>

            <div class="form-field">
                <label for="email">Email</label>
                <input type="email" id="email" name="email" placeholder="Enter your email" required>
            </div>

            <fieldset class="form-field">
                <legend>Gender</legend>
                <label class="gender-option">
                    <input type="radio" name="gender" value="Male" required>
                    Male
                </label>
                <label class="gender-option">
                    <input type="radio" name="gender" value="Female" required>
                    Female
                </label>
            </fieldset>

            <button type="submit" name="submit">Submit</button>
        </form>
    </main>
</body>
</html>