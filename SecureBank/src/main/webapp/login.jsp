<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>BlueVaultBank — Login</title>
    <link href="https://fonts.googleapis.com/css2?family=DM+Serif+Display:ital@0;1&family=DM+Sans:wght@300;400;500;600&display=swap" rel="stylesheet">
    <style>
        :root {
            --navy: #0a0f1e;
            --deep: #0d1628;
            --panel: rgba(255,255,255,0.04);
            --border: rgba(255,255,255,0.08);
            --border-focus: rgba(201,168,76,0.5);
            --gold: #c9a84c;
            --gold-light: #e8c97a;
            --blue-accent: #3b82f6;
            --text-muted: rgba(255,255,255,0.4);
            --text-dim: rgba(255,255,255,0.65);
            --error-bg: rgba(239,68,68,0.1);
            --error-border: rgba(239,68,68,0.3);
        }

        * { box-sizing: border-box; margin: 0; padding: 0; }

        body {
            background: var(--navy);
            color: #fff;
            font-family: 'DM Sans', sans-serif;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            overflow: hidden;
        }

        /* Atmospheric background */
        body::before {
            content: '';
            position: fixed;
            inset: 0;
            background:
                radial-gradient(ellipse 70% 70% at 15% 50%, rgba(59,130,246,0.13) 0%, transparent 60%),
                radial-gradient(ellipse 60% 60% at 85% 20%, rgba(201,168,76,0.09) 0%, transparent 55%),
                radial-gradient(ellipse 50% 50% at 80% 85%, rgba(59,130,246,0.07) 0%, transparent 55%);
            pointer-events: none;
        }

        /* Subtle grid */
        body::after {
            content: '';
            position: fixed;
            inset: 0;
            background-image:
                linear-gradient(rgba(255,255,255,0.018) 1px, transparent 1px),
                linear-gradient(90deg, rgba(255,255,255,0.018) 1px, transparent 1px);
            background-size: 55px 55px;
            pointer-events: none;
        }

        /* Floating orbs */
        .orb {
            position: fixed;
            border-radius: 50%;
            filter: blur(80px);
            pointer-events: none;
            animation: drift 12s ease-in-out infinite alternate;
        }

        .orb-1 {
            width: 320px; height: 320px;
            background: rgba(59,130,246,0.07);
            top: -80px; left: -80px;
            animation-delay: 0s;
        }

        .orb-2 {
            width: 260px; height: 260px;
            background: rgba(201,168,76,0.06);
            bottom: -60px; right: -60px;
            animation-delay: -5s;
        }

        @keyframes drift {
            from { transform: translate(0, 0) scale(1); }
            to   { transform: translate(30px, 20px) scale(1.08); }
        }

        /* ── SPLIT LAYOUT ── */
        .page {
            position: relative;
            z-index: 1;
            display: grid;
            grid-template-columns: 1fr 420px;
            min-height: 100vh;
            width: 100%;
        }

        /* Left panel — branding */
        .brand-panel {
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            padding: 48px 56px;
            animation: fadeLeft 0.8s ease both;
        }

        .brand-logo {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .brand-icon {
            width: 40px; height: 40px;
            background: linear-gradient(135deg, var(--gold), var(--gold-light));
            border-radius: 11px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 19px;
            box-shadow: 0 0 24px rgba(201,168,76,0.3);
        }

        .brand-wordmark {
            font-family: 'DM Serif Display', serif;
            font-size: 21px;
            letter-spacing: 0.02em;
        }

        .brand-wordmark span { color: var(--gold); }

        .brand-hero {
            max-width: 460px;
        }

        .brand-eyebrow {
            font-size: 11px;
            font-weight: 600;
            letter-spacing: 0.18em;
            text-transform: uppercase;
            color: var(--gold);
            margin-bottom: 20px;
        }

        .brand-headline {
            font-family: 'DM Serif Display', serif;
            font-size: clamp(36px, 4vw, 56px);
            line-height: 1.1;
            margin-bottom: 20px;
        }

        .brand-headline em {
            font-style: italic;
            color: var(--gold-light);
        }

        .brand-sub {
            font-size: 15px;
            color: var(--text-dim);
            line-height: 1.7;
            max-width: 360px;
            margin-bottom: 40px;
        }

        .trust-badges {
            display: flex;
            gap: 12px;
            flex-wrap: wrap;
        }

        .trust-badge {
            display: flex;
            align-items: center;
            gap: 7px;
            background: var(--panel);
            border: 1px solid var(--border);
            padding: 8px 14px;
            border-radius: 100px;
            font-size: 12px;
            color: var(--text-dim);
        }

        .trust-badge .dot {
            width: 6px; height: 6px;
            border-radius: 50%;
            background: #4ade80;
            box-shadow: 0 0 7px #4ade80;
            flex-shrink: 0;
        }

        .brand-footer {
            font-size: 12px;
            color: var(--text-muted);
        }

        /* ── RIGHT PANEL — form ── */
        .form-panel {
            background: rgba(255,255,255,0.025);
            border-left: 1px solid var(--border);
            display: flex;
            flex-direction: column;
            justify-content: center;
            padding: 56px 48px;
            animation: fadeRight 0.8s 0.1s ease both;
            backdrop-filter: blur(20px);
        }

        .form-header {
            margin-bottom: 36px;
        }

        .form-eyebrow {
            font-size: 11px;
            font-weight: 600;
            letter-spacing: 0.14em;
            text-transform: uppercase;
            color: var(--text-muted);
            margin-bottom: 8px;
        }

        .form-title {
            font-family: 'DM Serif Display', serif;
            font-size: 30px;
            line-height: 1.2;
            margin-bottom: 6px;
        }

        .form-desc {
            font-size: 13px;
            color: var(--text-muted);
        }

        /* Error */
        .error-box {
            display: flex;
            align-items: center;
            gap: 10px;
            background: var(--error-bg);
            border: 1px solid var(--error-border);
            border-radius: 10px;
            padding: 12px 14px;
            font-size: 13px;
            color: #fca5a5;
            margin-bottom: 20px;
            animation: shake 0.4s ease;
        }

        @keyframes shake {
            0%,100% { transform: translateX(0); }
            20%,60%  { transform: translateX(-6px); }
            40%,80%  { transform: translateX(6px); }
        }

        /* Fields */
        .field {
            margin-bottom: 16px;
        }

        .field-label {
            display: block;
            font-size: 11px;
            font-weight: 600;
            letter-spacing: 0.1em;
            text-transform: uppercase;
            color: var(--text-muted);
            margin-bottom: 8px;
        }

        .field-wrap {
            position: relative;
        }

        .field-icon {
            position: absolute;
            left: 14px;
            top: 50%;
            transform: translateY(-50%);
            font-size: 15px;
            pointer-events: none;
            opacity: 0.5;
        }

        .field-wrap input {
            width: 100%;
            padding: 13px 14px 13px 42px;
            background: rgba(255,255,255,0.05);
            border: 1px solid var(--border);
            border-radius: 10px;
            color: #fff;
            font-family: 'DM Sans', sans-serif;
            font-size: 14px;
            outline: none;
            transition: border-color 0.2s, background 0.2s, box-shadow 0.2s;
        }

        .field-wrap input::placeholder {
            color: rgba(255,255,255,0.25);
        }

        .field-wrap input:focus {
            border-color: var(--border-focus);
            background: rgba(201,168,76,0.04);
            box-shadow: 0 0 0 3px rgba(201,168,76,0.1);
        }

        /* Show/hide password toggle */
        .toggle-pw {
            position: absolute;
            right: 13px;
            top: 50%;
            transform: translateY(-50%);
            background: none;
            border: none;
            cursor: pointer;
            color: var(--text-muted);
            font-size: 15px;
            padding: 4px;
            transition: color 0.2s;
        }

        .toggle-pw:hover { color: var(--gold); }

        /* Submit */
        .submit-btn {
            width: 100%;
            padding: 14px;
            background: linear-gradient(135deg, var(--gold), var(--gold-light));
            border: none;
            border-radius: 10px;
            color: #0a0f1e;
            font-family: 'DM Sans', sans-serif;
            font-size: 14px;
            font-weight: 700;
            letter-spacing: 0.04em;
            cursor: pointer;
            margin-top: 8px;
            transition: all 0.25s cubic-bezier(0.34, 1.56, 0.64, 1);
            box-shadow: 0 4px 20px rgba(201,168,76,0.25);
        }

        .submit-btn:hover {
            transform: translateY(-2px) scale(1.01);
            box-shadow: 0 8px 28px rgba(201,168,76,0.4);
        }

        .submit-btn:active {
            transform: scale(0.98);
        }

        .divider {
            display: flex;
            align-items: center;
            gap: 12px;
            margin: 24px 0;
            color: var(--text-muted);
            font-size: 12px;
        }

        .divider::before, .divider::after {
            content: '';
            flex: 1;
            height: 1px;
            background: var(--border);
        }

        .register-link {
            text-align: center;
            font-size: 13px;
            color: var(--text-muted);
        }

        .register-link a {
            color: var(--gold);
            text-decoration: none;
            font-weight: 600;
            transition: color 0.2s;
        }

        .register-link a:hover {
            color: var(--gold-light);
            text-decoration: underline;
        }

        /* Animations */
        @keyframes fadeLeft {
            from { opacity: 0; transform: translateX(-24px); }
            to   { opacity: 1; transform: translateX(0); }
        }

        @keyframes fadeRight {
            from { opacity: 0; transform: translateX(24px); }
            to   { opacity: 1; transform: translateX(0); }
        }

        /* Responsive */
        @media (max-width: 820px) {
            .page { grid-template-columns: 1fr; }
            .brand-panel {
                padding: 32px 28px 24px;
                border-bottom: 1px solid var(--border);
            }
            .brand-hero { max-width: 100%; }
            .brand-headline { font-size: 32px; }
            .brand-footer { display: none; }
            .form-panel { padding: 36px 28px; border-left: none; }
        }
    </style>
</head>
<body>

<div class="orb orb-1"></div>
<div class="orb orb-2"></div>

<div class="page">

    <!-- ── LEFT: BRANDING ── -->
    <div class="brand-panel">
        <div class="brand-logo">
            <div class="brand-icon">🔷</div>
            <div class="brand-wordmark">Blue<span>Vault</span></div>
        </div>

        <div class="brand-hero">
            <div class="brand-eyebrow">Trusted since 1994</div>
            <h1 class="brand-headline">
                Banking that<br><em>works for you,</em><br>not against you.
            </h1>
            <p class="brand-sub">
                Manage your money with confidence. Instant transfers, real-time balances, and enterprise-grade security — all in one place.
            </p>
            <div class="trust-badges">
                <div class="trust-badge"><span class="dot"></span> 256-bit Encryption</div>
                <div class="trust-badge"><span class="dot"></span> RBI Regulated</div>
                <div class="trust-badge"><span class="dot"></span> 24/7 Support</div>
            </div>
        </div>

        <div class="brand-footer">© 2025 BlueVaultBank. All rights reserved.</div>
    </div>

    <!-- ── RIGHT: FORM ── -->
    <div class="form-panel">
        <div class="form-header">
            <div class="form-eyebrow">Welcome back</div>
            <div class="form-title">Sign in to your account</div>
            <div class="form-desc">Enter your credentials to access your dashboard.</div>
        </div>

        <%
            String error = (String) request.getAttribute("error");
            if (error != null) {
        %>
        <div class="error-box">
            <span>⚠️</span>
            <%= error %>
        </div>
        <%
            }
        %>

        <form action="LoginServlet" method="post">

            <div class="field">
                <label class="field-label" for="email">Email Address</label>
                <div class="field-wrap">
                    <span class="field-icon">✉️</span>
                    <input type="text" id="email" name="email" placeholder="you@example.com" required autocomplete="email">
                </div>
            </div>

            <div class="field">
                <label class="field-label" for="password">Password</label>
                <div class="field-wrap">
                    <span class="field-icon">🔑</span>
                    <input type="password" id="password" name="password" placeholder="Enter your password" required autocomplete="current-password">
                    <button type="button" class="toggle-pw" onclick="togglePw()" title="Show/hide password">👁</button>
                </div>
            </div>

            <button type="submit" class="submit-btn">Sign In →</button>

        </form>

        <div class="divider">or</div>

        <div class="register-link">
            Don't have an account? <a href="register.jsp">Create one free</a>
        </div>
    </div>

</div>

<script>
    function togglePw() {
        const pw = document.getElementById('password');
        const btn = document.querySelector('.toggle-pw');
        if (pw.type === 'password') {
            pw.type = 'text';
            btn.textContent = '🙈';
        } else {
            pw.type = 'password';
            btn.textContent = '👁';
        }
    }
</script>

</body>
</html>
