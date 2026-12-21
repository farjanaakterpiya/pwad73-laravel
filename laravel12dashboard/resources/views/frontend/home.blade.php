<!doctype html>
<html lang="{{ str_replace('_', '-', app()->getLocale()) }}">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="description" content="Manage products, categories, and team operations from one clear dashboard.">
    <title>{{ config('app.name', 'Dashboard') }}</title>
    <style>
        :root {
            --ink: #10213a;
            --muted: #64748b;
            --line: #e8edf5;
            --blue: #3157d5;
            --blue-dark: #2444ad;
            --pale: #f4f7fc;
            --white: #ffffff;
        }

        * { box-sizing: border-box; }

        html { scroll-behavior: smooth; }

        body {
            margin: 0;
            color: var(--ink);
            background: var(--white);
            font-family: Inter, ui-sans-serif, -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif;
            line-height: 1.6;
        }

        a { color: inherit; text-decoration: none; }

        .container {
            width: min(1120px, calc(100% - 40px));
            margin-inline: auto;
        }

        .navbar {
            height: 76px;
            display: flex;
            align-items: center;
            border-bottom: 1px solid rgba(232, 237, 245, 0.85);
            background: rgba(255, 255, 255, 0.95);
        }

        .nav-inner {
            display: flex;
            align-items: center;
            justify-content: space-between;
        }

        .brand {
            display: inline-flex;
            align-items: center;
            gap: 10px;
            font-size: 20px;
            font-weight: 800;
            letter-spacing: -0.5px;
        }

        .brand-mark {
            width: 38px;
            height: 38px;
            display: grid;
            place-items: center;
            border-radius: 11px;
            color: white;
            background: var(--blue);
            box-shadow: 0 8px 20px rgba(49, 87, 213, 0.22);
        }

        .nav-actions {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            min-height: 44px;
            padding: 10px 18px;
            border: 1px solid transparent;
            border-radius: 9px;
            font-weight: 700;
            transition: 180ms ease;
        }

        .btn:hover { transform: translateY(-1px); }

        .btn-secondary {
            color: var(--ink);
            border-color: var(--line);
            background: white;
        }

        .btn-primary {
            color: white;
            background: var(--blue);
            box-shadow: 0 10px 24px rgba(49, 87, 213, 0.18);
        }

        .btn-primary:hover { background: var(--blue-dark); }

        .hero {
            overflow: hidden;
            padding: 82px 0 68px;
            background:
                radial-gradient(circle at 85% 25%, rgba(49, 87, 213, 0.09), transparent 22rem),
                linear-gradient(180deg, #fff 0%, #fbfcff 100%);
        }

        .hero-grid {
            display: grid;
            grid-template-columns: 1.02fr 0.98fr;
            align-items: center;
            gap: 64px;
        }

        .eyebrow {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            margin-bottom: 18px;
            color: var(--blue);
            font-size: 13px;
            font-weight: 800;
            letter-spacing: 1.2px;
            text-transform: uppercase;
        }

        .eyebrow::before {
            content: "";
            width: 30px;
            height: 2px;
            background: var(--blue);
        }

        h1 {
            max-width: 680px;
            margin: 0 0 22px;
            font-size: clamp(44px, 6vw, 68px);
            line-height: 1.04;
            letter-spacing: -3.5px;
        }

        .hero-copy {
            max-width: 570px;
            margin: 0 0 32px;
            color: var(--muted);
            font-size: 18px;
        }

        .hero-actions {
            display: flex;
            flex-wrap: wrap;
            gap: 12px;
        }

        .hero-actions .btn { min-height: 52px; padding-inline: 22px; }

        .dashboard-preview {
            position: relative;
            min-height: 420px;
            padding: 18px;
            border: 1px solid var(--line);
            border-radius: 18px;
            background: #eef3fb;
            box-shadow: 0 30px 70px rgba(28, 52, 96, 0.16);
        }

        .preview-window {
            height: 100%;
            overflow: hidden;
            border: 1px solid #dde5f1;
            border-radius: 12px;
            background: white;
        }

        .preview-header {
            height: 48px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 0 16px;
            border-bottom: 1px solid var(--line);
        }

        .dots { display: flex; gap: 5px; }
        .dot { width: 7px; height: 7px; border-radius: 50%; background: #cbd5e1; }
        .preview-avatar { width: 24px; height: 24px; border-radius: 50%; background: #dfe7fb; }

        .preview-body { display: grid; grid-template-columns: 74px 1fr; min-height: 352px; }

        .preview-sidebar {
            padding: 20px 12px;
            border-right: 1px solid var(--line);
            background: #fbfcfe;
        }

        .preview-sidebar span {
            display: block;
            height: 8px;
            margin-bottom: 16px;
            border-radius: 20px;
            background: #e4eaf4;
        }

        .preview-sidebar span:first-child { background: #879cf0; }

        .preview-content { padding: 22px; }

        .preview-title {
            width: 132px;
            height: 12px;
            margin-bottom: 18px;
            border-radius: 20px;
            background: #b9c6dc;
        }

        .stat-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 10px;
            margin-bottom: 16px;
        }

        .stat-card {
            min-height: 82px;
            padding: 13px;
            border: 1px solid var(--line);
            border-radius: 9px;
        }

        .stat-card i {
            display: block;
            width: 34px;
            height: 34px;
            margin-bottom: 9px;
            border-radius: 8px;
            background: #edf1ff;
        }

        .stat-card b {
            display: block;
            width: 52%;
            height: 8px;
            border-radius: 20px;
            background: #ccd6e6;
        }

        .chart-card {
            height: 176px;
            display: flex;
            align-items: end;
            gap: 12px;
            padding: 20px 18px 16px;
            border: 1px solid var(--line);
            border-radius: 9px;
        }

        .chart-card span {
            flex: 1;
            height: var(--height);
            border-radius: 5px 5px 2px 2px;
            background: linear-gradient(180deg, #6684ea, #3157d5);
        }

        .features {
            padding: 74px 0 82px;
        }

        .section-heading {
            max-width: 640px;
            margin: 0 auto 38px;
            text-align: center;
        }

        .section-heading h2 {
            margin: 0 0 10px;
            font-size: clamp(32px, 4vw, 44px);
            letter-spacing: -2px;
            line-height: 1.15;
        }

        .section-heading p { margin: 0; color: var(--muted); }

        .feature-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 20px;
        }

        .feature-card {
            padding: 28px;
            border: 1px solid var(--line);
            border-radius: 14px;
            background: white;
            transition: 180ms ease;
        }

        .feature-card:hover {
            transform: translateY(-4px);
            box-shadow: 0 18px 40px rgba(28, 52, 96, 0.08);
        }

        .feature-icon {
            width: 46px;
            height: 46px;
            display: grid;
            place-items: center;
            margin-bottom: 20px;
            border-radius: 12px;
            color: var(--blue);
            background: #edf1ff;
        }

        .feature-card h3 { margin: 0 0 8px; font-size: 19px; }
        .feature-card p { margin: 0; color: var(--muted); font-size: 15px; }

        footer {
            border-top: 1px solid var(--line);
            padding: 24px 0;
        }

        .footer-inner {
            display: flex;
            align-items: center;
            justify-content: space-between;
            color: var(--muted);
            font-size: 14px;
        }

        @media (max-width: 900px) {
            .hero { padding-top: 58px; }
            .hero-grid { grid-template-columns: 1fr; gap: 44px; }
            .hero-copy { max-width: 650px; }
            .dashboard-preview { max-width: 680px; width: 100%; }
        }

        @media (max-width: 680px) {
            .container { width: min(100% - 28px, 1120px); }
            .navbar { height: 68px; }
            .brand { font-size: 17px; }
            .brand-mark { width: 34px; height: 34px; }
            .nav-actions .btn-secondary { display: none; }
            .nav-actions .btn { min-height: 40px; padding-inline: 14px; }
            h1 { letter-spacing: -2.2px; }
            .hero { padding: 48px 0 56px; }
            .hero-copy { font-size: 16px; }
            .dashboard-preview { min-height: 330px; padding: 10px; }
            .preview-body { grid-template-columns: 52px 1fr; min-height: 262px; }
            .preview-content { padding: 14px; }
            .chart-card { height: 136px; }
            .stat-card { min-height: 68px; padding: 9px; }
            .stat-card i { width: 28px; height: 28px; }
            .feature-grid { grid-template-columns: 1fr; }
            .features { padding: 58px 0 64px; }
            .footer-inner { flex-direction: column; gap: 8px; text-align: center; }
        }
    </style>
</head>
<body>
    <header class="navbar">
        <div class="container nav-inner">
            <a class="brand" href="{{ url('/') }}" aria-label="Go to home">
                <span class="brand-mark" aria-hidden="true">
                    <svg width="20" height="20" viewBox="0 0 24 24" fill="none">
                        <path d="M4 13.5V20h6.5v-6.5H4ZM13.5 4v6.5H20V4h-6.5ZM4 4v6.5h6.5V4H4Zm9.5 9.5V20H20v-6.5h-6.5Z" fill="currentColor"/>
                    </svg>
                </span>
                {{ config('app.name', 'Dashboard') }}
            </a>

            <nav class="nav-actions" aria-label="Primary navigation">
                @auth
                    <a class="btn btn-secondary" href="{{ route('dashboard') }}">Dashboard</a>
                    <form method="POST" action="{{ route('logout') }}">
                        @csrf
                        <button class="btn btn-primary" type="submit">Log out</button>
                    </form>
                @else
                    <a class="btn btn-secondary" href="{{ route('login') }}">Log in</a>
                    @if (Route::has('register'))
                        <a class="btn btn-primary" href="{{ route('register') }}">Get started</a>
                    @endif
                @endauth
            </nav>
        </div>
    </header>

    <main>
        <section class="hero">
            <div class="container hero-grid">
                <div>
                    <div class="eyebrow">Business workspace</div>
                    <h1>Manage your work with clarity.</h1>
                    <p class="hero-copy">
                        Keep products, categories, and daily operations organized in one simple,
                        secure dashboard built for efficient teams.
                    </p>
                    <div class="hero-actions">
                        @auth
                            <a class="btn btn-primary" href="{{ route('dashboard') }}">Open dashboard</a>
                            <a class="btn btn-secondary" href="{{ url('/products') }}">View products</a>
                        @else
                            <a class="btn btn-primary" href="{{ route('login') }}">Sign in to continue</a>
                            @if (Route::has('register'))
                                <a class="btn btn-secondary" href="{{ route('register') }}">Create an account</a>
                            @endif
                        @endauth
                    </div>
                </div>

                <div class="dashboard-preview" aria-label="Dashboard preview">
                    <div class="preview-window">
                        <div class="preview-header">
                            <div class="dots"><span class="dot"></span><span class="dot"></span><span class="dot"></span></div>
                            <span class="preview-avatar"></span>
                        </div>
                        <div class="preview-body">
                            <div class="preview-sidebar">
                                <span></span><span></span><span></span><span></span><span></span>
                            </div>
                            <div class="preview-content">
                                <div class="preview-title"></div>
                                <div class="stat-grid">
                                    <div class="stat-card"><i></i><b></b></div>
                                    <div class="stat-card"><i></i><b></b></div>
                                    <div class="stat-card"><i></i><b></b></div>
                                </div>
                                <div class="chart-card">
                                    <span style="--height: 38%"></span>
                                    <span style="--height: 62%"></span>
                                    <span style="--height: 48%"></span>
                                    <span style="--height: 78%"></span>
                                    <span style="--height: 58%"></span>
                                    <span style="--height: 88%"></span>
                                    <span style="--height: 72%"></span>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <section class="features" id="features">
            <div class="container">
                <div class="section-heading">
                    <h2>Everything you need, in one place</h2>
                    <p>A focused workspace for keeping your catalog and operations organized.</p>
                </div>
                <div class="feature-grid">
                    <article class="feature-card">
                        <div class="feature-icon" aria-hidden="true">
                            <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                                <path d="M20 13V7a2 2 0 0 0-2-2H6a2 2 0 0 0-2 2v10a2 2 0 0 0 2 2h7"/>
                                <path d="m8 9 4 4 4-4M12 13v5M16 19h6"/>
                            </svg>
                        </div>
                        <h3>Product management</h3>
                        <p>Add, update, and organize products with a clear and consistent workflow.</p>
                    </article>

                    <article class="feature-card">
                        <div class="feature-icon" aria-hidden="true">
                            <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                                <rect x="3" y="3" width="7" height="7" rx="1"/><rect x="14" y="3" width="7" height="7" rx="1"/>
                                <rect x="3" y="14" width="7" height="7" rx="1"/><rect x="14" y="14" width="7" height="7" rx="1"/>
                            </svg>
                        </div>
                        <h3>Category control</h3>
                        <p>Structure your catalog with clean categories that are easy to maintain.</p>
                    </article>

                    <article class="feature-card">
                        <div class="feature-icon" aria-hidden="true">
                            <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                                <path d="M3 3v18h18"/><path d="m7 16 4-4 3 3 5-7"/>
                            </svg>
                        </div>
                        <h3>Clear reporting</h3>
                        <p>View the information that matters and make confident operational decisions.</p>
                    </article>
                </div>
            </div>
        </section>
    </main>

    <footer>
        <div class="container footer-inner">
            <span>&copy; {{ date('Y') }} {{ config('app.name', 'Dashboard') }}</span>
            <span>Secure team workspace</span>
        </div>
    </footer>
</body>
</html>