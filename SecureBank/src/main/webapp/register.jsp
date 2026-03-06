<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>BlueVaultBank — Create Account</title>
    <link href="https://fonts.googleapis.com/css2?family=DM+Serif+Display:ital@0;1&family=DM+Sans:wght@300;400;500;600&display=swap" rel="stylesheet">
    <style>
        :root {
            --navy: #0a0f1e;
            --panel: rgba(255,255,255,0.04);
            --border: rgba(255,255,255,0.08);
            --border-focus: rgba(201,168,76,0.5);
            --gold: #c9a84c;
            --gold-light: #e8c97a;
            --blue-accent: #3b82f6;
            --green: #4ade80;
            --text-muted: rgba(255,255,255,0.4);
            --text-dim: rgba(255,255,255,0.65);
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

        body::before {
            content: '';
            position: fixed;
            inset: 0;
            background:
                radial-gradient(ellipse 70% 60% at 90% 10%, rgba(201,168,76,0.09) 0%, transparent 60%),
                radial-gradient(ellipse 60% 55% at 10% 80%, rgba(59,130,246,0.09) 0%, transparent 55%),
                radial-gradient(ellipse 50% 50% at 50% 50%, rgba(74,222,128,0.04) 0%, transparent 60%);
            pointer-events: none;
        }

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

        .orb {
            position: fixed; border-radius: 50%;
            filter: blur(90px); pointer-events: none;
            animation: drift 14s ease-in-out infinite alternate;
        }
        .orb-1 { width: 340px; height: 340px; background: rgba(201,168,76,0.06); top: -100px; right: -80px; }
        .orb-2 { width: 300px; height: 300px; background: rgba(59,130,246,0.06); bottom: -80px; left: -80px; animation-delay: -7s; }

        @keyframes drift {
            from { transform: translate(0,0) scale(1); }
            to   { transform: translate(20px,15px) scale(1.07); }
        }

        /* ── SPLIT LAYOUT ── */
        .page {
            position: relative;
            z-index: 1;
            display: grid;
            grid-template-columns: 380px 1fr;
            min-height: 100vh;
            width: 100%;
        }

        /* ── LEFT: FORM ── */
        .form-panel {
            background: rgba(255,255,255,0.025);
            border-right: 1px solid var(--border);
            display: flex;
            flex-direction: column;
            justify-content: center;
            padding: 52px 44px;
            backdrop-filter: blur(20px);
            animation: fadeLeft 0.75s ease both;
        }

        @keyframes fadeLeft {
            from { opacity: 0; transform: translateX(-22px); }
            to   { opacity: 1; transform: translateX(0); }
        }

        .brand {
            display: flex;
            align-items: center;
            gap: 10px;
            margin-bottom: 40px;
        }

        .brand-icon {
            width: 34px; height: 34px;
            background: linear-gradient(135deg, var(--gold), var(--gold-light));
            border-radius: 9px;
            display: flex; align-items: center; justify-content: center;
            font-size: 16px;
            box-shadow: 0 0 18px rgba(201,168,76,0.28);
        }

        .brand-name {
            font-family: 'DM Serif Display', serif;
            font-size: 17px;
        }
        .brand-name span { color: var(--gold); }

        .form-eyebrow {
            font-size: 11px;
            font-weight: 600;
            letter-spacing: 0.15em;
            text-transform: uppercase;
            color: var(--gold);
            margin-bottom: 8px;
        }

        .form-title {
            font-family: 'DM Serif Display', serif;
            font-size: 28px;
            line-height: 1.2;
            margin-bottom: 6px;
        }

        .form-desc {
            font-size: 13px;
            color: var(--text-muted);
            margin-bottom: 28px;
        }

        /* Messages */
        .msg-box {
            display: flex;
            align-items: center;
            gap: 10px;
            padding: 12px 14px;
            border-radius: 10px;
            font-size: 13px;
            font-weight: 500;
            margin-bottom: 20px;
            animation: shake 0.4s ease;
        }
        .msg-box.error   { background: rgba(239,68,68,0.1);  border: 1px solid rgba(239,68,68,0.25);  color: #fca5a5; }
        .msg-box.success { background: rgba(74,222,128,0.1); border: 1px solid rgba(74,222,128,0.25); color: #86efac; animation: fadeUp 0.4s ease; }

        @keyframes shake {
            0%,100% { transform: translateX(0); }
            20%,60%  { transform: translateX(-5px); }
            40%,80%  { transform: translateX(5px); }
        }

        @keyframes fadeUp {
            from { opacity: 0; transform: translateY(8px); }
            to   { opacity: 1; transform: translateY(0); }
        }

        /* Fields */
        .field { margin-bottom: 14px; }

        .field-label {
            display: block;
            font-size: 11px;
            font-weight: 600;
            letter-spacing: 0.1em;
            text-transform: uppercase;
            color: var(--text-muted);
            margin-bottom: 7px;
        }

        .field-wrap { position: relative; }

        .field-icon {
            position: absolute;
            left: 13px; top: 50%;
            transform: translateY(-50%);
            font-size: 14px;
            pointer-events: none;
            opacity: 0.45;
        }

        .field-wrap input {
            width: 100%;
            padding: 12px 12px 12px 40px;
            background: rgba(255,255,255,0.05);
            border: 1px solid var(--border);
            border-radius: 10px;
            color: #fff;
            font-family: 'DM Sans', sans-serif;
            font-size: 14px;
            outline: none;
            transition: border-color 0.2s, background 0.2s, box-shadow 0.2s;
        }

        .field-wrap input::placeholder { color: rgba(255,255,255,0.22); }

        .field-wrap input:focus {
            border-color: var(--border-focus);
            background: rgba(201,168,76,0.04);
            box-shadow: 0 0 0 3px rgba(201,168,76,0.1);
        }

        /* Password strength */
        .strength-bar {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 4px;
            margin-top: 8px;
        }

        .strength-bar span {
            height: 3px;
            border-radius: 2px;
            background: rgba(255,255,255,0.1);
            transition: background 0.3s;
        }

        .strength-bar.s1 span:nth-child(1)                               { background: #ef4444; }
        .strength-bar.s2 span:nth-child(-n+2)                            { background: #f97316; }
        .strength-bar.s3 span:nth-child(-n+3)                            { background: #facc15; }
        .strength-bar.s4 span:nth-child(-n+4)                            { background: #4ade80; }

        .strength-text {
            font-size: 11px;
            color: var(--text-muted);
            margin-top: 5px;
        }

        /* Balance prefix */
        .balance-prefix {
            position: absolute;
            left: 13px; top: 50%;
            transform: translateY(-50%);
            font-family: 'DM Serif Display', serif;
            font-size: 16px;
            color: var(--gold);
            pointer-events: none;
        }

        /* Toggle pw */
        .toggle-pw {
            position: absolute;
            right: 11px; top: 50%;
            transform: translateY(-50%);
            background: none; border: none;
            cursor: pointer;
            color: var(--text-muted);
            font-size: 14px;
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
            letter-spacing: 0.03em;
            cursor: pointer;
            margin-top: 4px;
            transition: all 0.25s cubic-bezier(0.34, 1.56, 0.64, 1);
            box-shadow: 0 4px 20px rgba(201,168,76,0.25);
        }

        .submit-btn:hover {
            transform: translateY(-2px) scale(1.01);
            box-shadow: 0 8px 28px rgba(201,168,76,0.4);
        }

        .submit-btn:active { transform: scale(0.98); }

        .divider {
            display: flex; align-items: center; gap: 12px;
            margin: 20px 0;
            color: var(--text-muted);
            font-size: 12px;
        }
        .divider::before, .divider::after { content: ''; flex: 1; height: 1px; background: var(--border); }

        .login-link {
            text-align: center;
            font-size: 13px;
            color: var(--text-muted);
        }
        .login-link a {
            color: var(--gold);
            text-decoration: none;
            font-weight: 600;
            transition: color 0.2s;
        }
        .login-link a:hover { color: var(--gold-light); text-decoration: underline; }

        /* ── RIGHT: BRAND PANEL ── */
        .brand-panel {
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            padding: 52px 56px;
            animation: fadeRight 0.75s 0.1s ease both;
        }

        @keyframes fadeRight {
            from { opacity: 0; transform: translateX(22px); }
            to   { opacity: 1; transform: translateX(0); }
        }

        .brand-panel-logo {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .brand-panel-icon {
            width: 34px; height: 34px;
            background: linear-gradient(135deg, var(--gold), var(--gold-light));
            border-radius: 9px;
            display: flex; align-items: center; justify-content: center;
            font-size: 16px;
            box-shadow: 0 0 18px rgba(201,168,76,0.28);
        }

        .brand-panel-name {
            font-family: 'DM Serif Display', serif;
            font-size: 17px;
        }
        .brand-panel-name span { color: var(--gold); }

        .brand-hero {
            max-width: 420px;
        }

        .brand-eyebrow {
            font-size: 11px;
            font-weight: 600;
            letter-spacing: 0.18em;
            text-transform: uppercase;
            color: var(--gold);
            margin-bottom: 18px;
        }

        .brand-headline {
            font-family: 'DM Serif Display', serif;
            font-size: clamp(34px, 3.5vw, 52px);
            line-height: 1.1;
            margin-bottom: 18px;
        }
        .brand-headline em { font-style: italic; color: var(--gold-light); }

        .brand-sub {
            font-size: 14px;
            color: var(--text-dim);
            line-height: 1.75;
            max-width: 360px;
            margin-bottom: 36px;
        }

        /* Perks list */
        .perks { display: flex; flex-direction: column; gap: 14px; }

        .perk {
            display: flex;
            align-items: flex-start;
            gap: 14px;
            padding: 16px 18px;
            background: var(--panel);
            border: 1px solid var(--border);
            border-radius: 14px;
            transition: border-color 0.2s, transform 0.2s;
        }

        .perk:hover {
            border-color: rgba(201,168,76,0.2);
            transform: translateX(4px);
        }

        .perk-icon { font-size: 22px; flex-shrink: 0; margin-top: 1px; }

        .perk-title { font-size: 13px; font-weight: 600; margin-bottom: 3px; }
        .perk-desc  { font-size: 12px; color: var(--text-muted); line-height: 1.5; }

        .brand-footer {
            font-size: 12px;
            color: var(--text-muted);
        }

        /* Responsive */
        @media (max-width: 860px) {
            .page { grid-template-columns: 1fr; }
            .form-panel { border-right: none; border-bottom: 1px solid var(--border); padding: 36px 28px; }
            .brand-panel { padding: 36px 28px; }
            .brand-footer { display: none; }
        }
    </style>
</head>
<body>

<div class="orb orb-1"></div>
<div class="orb orb-2"></div>

<div class="page">

    <!-- ── LEFT: FORM ── -->
    <div class="form-panel">

        <div class="brand">
            <div class="brand-icon">🔷</div>
            <div class="brand-name">Blue<span>Vault</span></div>
        </div>

        <div class="form-eyebrow">New Account</div>
        <div class="form-title">Create your account</div>
        <div class="form-desc">Join thousands of customers managing their money smarter.</div>

        <%
            String error = (String) request.getAttribute("error");
            String success = (String) request.getAttribute("success");
            if (error != null) {
        %>
        <div class="msg-box error"><span>⚠️</span><%= error %></div>
        <%
            }
            if (success != null) {
        %>
        <div class="msg-box success"><span>✅</span><%= success %></div>
        <%
            }
        %>

        <form action="RegisterServlet" method="post">

            <div class="field">
                <label class="field-label" for="name">Full Name</label>
                <div class="field-wrap">
                    <span class="field-icon">👤</span>
                    <input type="text" id="name" name="name" placeholder="Arjun Sharma" required autocomplete="name">
                </div>
            </div>

            <div class="field">
                <label class="field-label" for="email">Email Address</label>
                <div class="field-wrap">
                    <span class="field-icon">✉️</span>
                    <input type="email" id="email" name="email" placeholder="you@example.com" required autocomplete="email">
                </div>
            </div>

            <div class="field">
                <label class="field-label" for="password">Password</label>
                <div class="field-wrap">
                    <span class="field-icon">🔑</span>
                    <input type="password" id="password" name="password" placeholder="Create a strong password" required autocomplete="new-password" oninput="checkStrength(this.value)">
                    <button type="button" class="toggle-pw" onclick="togglePw()" title="Show/hide">👁</button>
                </div>
                <div class="strength-bar" id="sbar">
                    <span></span><span></span><span></span><span></span>
                </div>
                <div class="strength-text" id="stext"></div>
            </div>

            <div class="field">
                <label class="field-label" for="balance">Initial Deposit</label>
                <div class="field-wrap">
                    <span class="balance-prefix">₹</span>
                    <input type="number" id="balance" name="balance" step="0.01" min="0" placeholder="0.00" required style="padding-left:30px;">
                </div>
            </div>

            <button type="submit" class="submit-btn">Create My Account →</button>

        </form>

        <div class="divider">or</div>

        <div class="login-link">
            Already have an account? <a href="login.jsp">Sign in</a>
        </div>

    </div>

    <!-- ── RIGHT: BRAND ── -->
    <div class="brand-panel">

        <div class="brand-panel-logo">
            <div class="brand-panel-icon">🔷</div>
            <div class="brand-panel-name">Blue<span>Vault</span></div>
        </div>

        <div class="brand-hero">
            <div class="brand-eyebrow">Why BlueVault?</div>
            <h1 class="brand-headline">
                Everything you need,<br><em>nothing you don't.</em>
            </h1>
            <p class="brand-sub">
                Open your account in under 2 minutes. No paperwork, no branch visits, no hidden charges.
            </p>

            <div class="perks">
                <div class="perk">
                    <div class="perk-icon">⚡</div>
                    <div>
                        <div class="perk-title">Instant Account Activation</div>
                        <div class="perk-desc">Your account is live the moment you register — start transacting immediately.</div>
                    </div>
                </div>
                <div class="perk">
                    <div class="perk-icon">🔒</div>
                    <div>
                        <div class="perk-title">Bank-Grade Security</div>
                        <div class="perk-desc">256-bit encryption and multi-layer authentication protect every rupee.</div>
                    </div>
                </div>
                <div class="perk">
                    <div class="perk-icon">💸</div>
                    <div>
                        <div class="perk-title">Zero Fees, Always</div>
                        <div class="perk-desc">No monthly charges, no transfer fees. Your money stays yours.</div>
                    </div>
                </div>
            </div>
        </div>

        <div class="brand-footer">© 2025 BlueVaultBank. All rights reserved.</div>

    </div>

</div>

<script>
    function togglePw() {
        const pw = document.getElementById('password');
        const btn = document.querySelector('.toggle-pw');
        pw.type = pw.type === 'password' ? 'text' : 'password';
        btn.textContent = pw.type === 'password' ? '👁' : '🙈';
    }

    const levels = ['', 'Weak', 'Fair', 'Good', 'Strong'];
    function checkStrength(val) {
        let score = 0;
        if (val.length >= 8)               score++;
        if (/[A-Z]/.test(val))             score++;
        if (/[0-9]/.test(val))             score++;
        if (/[^A-Za-z0-9]/.test(val))      score++;
        const bar  = document.getElementById('sbar');
        const text = document.getElementById('stext');
        bar.className = 'strength-bar' + (val.length ? ' s' + score : '');
        text.textContent = val.length ? levels[score] + ' password' : '';
    }
</script>

</body>
</html>
