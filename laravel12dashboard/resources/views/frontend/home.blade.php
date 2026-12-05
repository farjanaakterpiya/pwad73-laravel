<!doctype html>
<html lang="{{ str_replace('_', '-', app()->getLocale()) }}">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>{{ config('app.name', 'Dashboard') }}</title>
    <style>
        body {
            max-width: 42rem;
            margin: 4rem auto;
            padding: 0 1rem;
            font-family: Arial, sans-serif;
            line-height: 1.5;
        }

        a {
            display: inline-block;
            padding: 0.6rem 1rem;
            color: white;
            background: #2563eb;
            text-decoration: none;
            border-radius: 0.25rem;
        }
    </style>
</head>
<body>
    <main>
        <h1>Welcome</h1>
        <p>Sign in to access the dashboard.</p>
        @auth
            <a href="{{ route('dashboard') }}">Go to dashboard</a>
        @else
            <a href="{{ route('login') }}">Log in</a>
        @endauth
    </main>
</body>
</html>