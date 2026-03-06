<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>BlueVaultBank — Withdraw</title>
    <link href="https://fonts.googleapis.com/css2?family=DM+Serif+Display:ital@0;1&family=DM+Sans:wght@300;400;500;600&display=swap" rel="stylesheet">
    <style>
        :root {
            --navy: #0a0f1e;
            --panel: rgba(255,255,255,0.04);
            --border: rgba(255,255,255,0.08);
            --border-focus: rgba(251,146,60,0.55);
            --orange: #fb923c;
            --orange-light: #fdba74;
            --orange-dim: rgba(251,146,60,0.1);
            --gold: #c9a84c;
            --gold-light: #e8c97a;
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
            position: fixed; inset: 0;
            background:
                radial-gradient(ellipse 65% 60% at 80% 20%, rgba(251,146,60,0.1) 0%, transparent 60%),
                radial-gradient(ellipse 55% 55% at 15% 80%, rgba(59,130,246,0.07) 0%, transparent 55%),
                radial-gradient(ellipse 45% 45% at 50% 50%, rgba(251,146,60,0.03) 0%, transparent 60%);
            pointer-events: none;
        }

        body::after {
            content: '';
            position: fixed; inset: 0;
            background-image:
                linear-gradient(rgba(255,255,255,0.018) 1px, transparent 1px),
                linear-gradient(90deg, rgba(255,255,255,0.018) 1px, transparent 1px);
            background-size: 55px 55px;
            pointer-events: none;
        }

        .orb {
            position: fixed; border-radius: 50%;
            filter: blur(90px); pointer-events: none;
            animation: drift 13s ease-in-out infinite alternate;
        }
        .orb-1 { width: 360px; height: 360px; background: rgba(251,146,60,0.07); top: -100px; right: -90px; }
        .orb-2 { width: 280px; height: 280px; background: rgba(59,130,246,0.05); bottom: -80px; left: -70px; animation-delay: -5s; }

        @keyframes drift {
            from { transform: translate(0,0) scale(1); }
            to   { transform: translate(20px,14px) scale(1.07); }
        }

        /* ── PAGE ── */
        .page {
            position: relative; z-index: 1;
            width: 100%; max-width: 480px;
            padding: 24px;
            animation: fadeUp 0.65s ease both;
        }

        @keyframes fadeUp {
            from { opacity: 0; transform: translateY(22px); }
            to   { opacity: 1; transform: translateY(0); }
        }

        /* ── TOPBAR ── */
        .topbar {
            display: flex; align-items: center;
            justify-content: space-between;
            margin-bottom: 28px;
        }

        .brand { display: flex; align-items: center; gap: 10px; }

        .brand-icon {
            width: 34px; height: 34px;
            background: linear-gradient(135deg, var(--gold), var(--gold-light));
            border-radius: 9px;
            display: flex; align-items: center; justify-content: center;
            font-size: 16px;
            box-shadow: 0 0 18px rgba(201,168,76,0.28);
        }

        .brand-name { font-family: 'DM Serif Display', serif; font-size: 17px; }
        .brand-name span { color: var(--gold); }

        .back-btn {
            display: flex; align-items: center; gap: 6px;
            background: var(--panel); border: 1px solid var(--border);
            color: var(--text-dim); font-family: 'DM Sans', sans-serif;
            font-size: 12px; font-weight: 500;
            padding: 7px 14px; border-radius: 8px;
            text-decoration: none; transition: all 0.2s;
        }
        .back-btn:hover { border-color: rgba(255,255,255,0.15); color: #fff; background: rgba(255,255,255,0.07); }

        /* ── CARD ── */
        .card {
            background: rgba(255,255,255,0.03);
            border: 1px solid var(--border);
            border-radius: 24px;
            padding: 40px 36px;
            backdrop-filter: blur(20px);
        }

        .card-eyebrow {
            font-size: 11px; font-weight: 600;
            letter-spacing: 0.15em; text-transform: uppercase;
            color: var(--orange-light); margin-bottom: 8px;
        }

        .card-title {
            font-family: 'DM Serif Display', serif;
            font-size: 30px; line-height: 1.15; margin-bottom: 6px;
        }

        .card-sub { font-size: 13px; color: var(--text-muted); margin-bottom: 28px; }

        /* Messages */
        .msg-box {
            display: flex; align-items: center; gap: 10px;
            padding: 13px 15px; border-radius: 11px;
            font-size: 13px; font-weight: 500; margin-bottom: 22px;
        }
        .msg-box.error   { background: rgba(239,68,68,0.1);  border: 1px solid rgba(239,68,68,0.25);  color: #fca5a5; animation: shake 0.4s ease; }
        .msg-box.success { background: rgba(74,222,128,0.1); border: 1px solid rgba(74,222,128,0.25); color: #86efac; animation: fadeUp 0.4s ease; }

        @keyframes shake {
            0%,100% { transform: translateX(0); }
            20%,60%  { transform: translateX(-5px); }
            40%,80%  { transform: translateX(5px); }
        }

        /* ── ATM VISUAL ── */
        .atm-display {
            background: linear-gradient(135deg, rgba(251,146,60,0.08), rgba(251,146,60,0.03));
            border: 1px solid rgba(251,146,60,0.18);
            border-radius: 16px;
            padding: 20px 22px;
            margin-bottom: 28px;
            display: flex;
            align-items: center;
            gap: 18px;
        }

        .atm-icon-wrap {
            width: 56px; height: 56px;
            border-radius: 14px;
            background: rgba(251,146,60,0.12);
            border: 1px solid rgba(251,146,60,0.22);
            display: flex; align-items: center; justify-content: center;
            font-size: 26px;
            flex-shrink: 0;
        }

        .atm-info { flex: 1; }

        .atm-label {
            font-size: 11px; font-weight: 600;
            letter-spacing: 0.1em; text-transform: uppercase;
            color: var(--text-muted); margin-bottom: 4px;
        }

        .atm-amount {
            font-family: 'DM Serif Display', serif;
            font-size: 28px;
            color: var(--orange-light);
            line-height: 1;
            transition: all 0.2s;
        }

        .atm-note {
            font-size: 11px; color: var(--text-muted);
            margin-top: 4px;
        }

        /* Quick amounts */
        .quick-label {
            font-size: 11px; font-weight: 600;
            letter-spacing: 0.1em; text-transform: uppercase;
            color: var(--text-muted); margin-bottom: 10px;
        }

        .quick-amounts {
            display: grid; grid-template-columns: repeat(4, 1fr);
            gap: 8px; margin-bottom: 20px;
        }

        .quick-btn {
            background: var(--orange-dim);
            border: 1px solid rgba(251,146,60,0.18);
            border-radius: 9px; padding: 9px 6px;
            text-align: center;
            font-family: 'DM Sans', sans-serif;
            font-size: 13px; font-weight: 600;
            color: var(--orange-light);
            cursor: pointer; transition: all 0.18s;
        }

        .quick-btn:hover, .quick-btn.active {
            background: rgba(251,146,60,0.18);
            border-color: rgba(251,146,60,0.4);
            transform: translateY(-1px);
        }

        /* Field */
        .field { margin-bottom: 20px; }

        .field-label {
            display: block; font-size: 11px; font-weight: 600;
            letter-spacing: 0.1em; text-transform: uppercase;
            color: var(--text-muted); margin-bottom: 7px;
        }

        .field-wrap { position: relative; }

        .amount-prefix {
            position: absolute; left: 14px; top: 50%;
            transform: translateY(-50%);
            font-family: 'DM Serif Display', serif;
            font-size: 20px; color: var(--orange);
            pointer-events: none; line-height: 1;
        }

        .field-wrap input[type="number"] {
            width: 100%;
            padding: 16px 16px 16px 40px;
            background: rgba(251,146,60,0.04);
            border: 1px solid rgba(251,146,60,0.2);
            border-radius: 12px;
            color: #fff; font-family: 'DM Serif Display', serif;
            font-size: 28px; outline: none;
            transition: border-color 0.2s, background 0.2s, box-shadow 0.2s;
            -moz-appearance: textfield;
        }

        .field-wrap input[type="number"]::-webkit-outer-spin-button,
        .field-wrap input[type="number"]::-webkit-inner-spin-button { -webkit-appearance: none; }

        .field-wrap input[type="number"]::placeholder {
            color: rgba(255,255,255,0.18);
            font-family: 'DM Sans', sans-serif;
            font-size: 15px;
        }

        .field-wrap input[type="number"]:focus {
            border-color: var(--border-focus);
            background: rgba(251,146,60,0.07);
            box-shadow: 0 0 0 3px rgba(251,146,60,0.1);
        }

        /* Warning note */
        .warn-note {
            display: flex; align-items: center; gap: 8px;
            background: rgba(251,146,60,0.07);
            border: 1px solid rgba(251,146,60,0.15);
            border-radius: 10px; padding: 10px 14px;
            font-size: 12px; color: var(--orange-light);
            margin-bottom: 18px;
        }

        /* Submit */
        .submit-btn {
            width: 100%; padding: 15px;
            background: linear-gradient(135deg, #ea580c, #fb923c);
            border: none; border-radius: 12px;
            color: #fff; font-family: 'DM Sans', sans-serif;
            font-size: 15px; font-weight: 700; letter-spacing: 0.03em;
            cursor: pointer;
            transition: all 0.25s cubic-bezier(0.34, 1.56, 0.64, 1);
            box-shadow: 0 4px 20px rgba(251,146,60,0.28);
            display: flex; align-items: center; justify-content: center; gap: 8px;
        }

        .submit-btn:hover {
            transform: translateY(-2px) scale(1.01);
            box-shadow: 0 8px 30px rgba(251,146,60,0.42);
        }

        .submit-btn:active { transform: scale(0.98); }

        /* Info strip */
        .info-strip { display: flex; gap: 8px; margin-top: 20px; }

        .info-item {
            flex: 1; background: var(--panel);
            border: 1px solid var(--border);
            border-radius: 10px; padding: 10px 12px; text-align: center;
        }

        .info-val { font-size: 12px; font-weight: 600; color: var(--orange-light); margin-bottom: 3px; }
        .info-key { font-size: 10px; color: var(--text-muted); letter-spacing: 0.06em; text-transform: uppercase; }

        /* Responsive */
        @media (max-width: 500px) {
            .page { padding: 16px; }
            .card { padding: 28px 20px; }
        }
    </style>
</head>
<body>

<div class="orb orb-1"></div>
<div class="orb orb-2"></div>

<div class="page">

    <!-- TOPBAR -->
    <div class="topbar">
        <div class="brand">
            <div class="brand-icon">🔷</div>
            <div class="brand-name">Blue<span>Vault</span></div>
        </div>
        <a href="DashboardServlet" class="back-btn">
            <svg width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><polyline points="15 18 9 12 15 6"/></svg>
            Dashboard
        </a>
    </div>

    <!-- CARD -->
    <div class="card">

        <div class="card-eyebrow">Withdraw Funds</div>
        <div class="card-title">Take out cash</div>
        <div class="card-sub">Withdrawals are instant and fee-free.</div>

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

        <!-- ATM display -->
        <div class="atm-display">
            <div class="atm-icon-wrap">🏧</div>
            <div class="atm-info">
                <div class="atm-label">Withdrawal Amount</div>
                <div class="atm-amount" id="atm-amount">₹ —</div>
                <div class="atm-note">Debited instantly from your account</div>
            </div>
        </div>

        <!-- Quick amounts -->
        <div class="quick-label">Quick Select</div>
        <div class="quick-amounts">
            <button type="button" class="quick-btn" onclick="setAmount(500)">₹500</button>
            <button type="button" class="quick-btn" onclick="setAmount(1000)">₹1K</button>
            <button type="button" class="quick-btn" onclick="setAmount(5000)">₹5K</button>
            <button type="button" class="quick-btn" onclick="setAmount(10000)">₹10K</button>
        </div>

        <form action="WithdrawServlet" method="post">

            <div class="field">
                <label class="field-label" for="amount">Amount</label>
                <div class="field-wrap">
                    <span class="amount-prefix">₹</span>
                    <input type="number" id="amount" name="amount"
                           step="0.01" min="1" placeholder="0.00" required
                           oninput="updateDisplay(this.value)">
                </div>
            </div>

            <div class="warn-note">
                <svg width="13" height="13" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2"><circle cx="12" cy="12" r="10"/><line x1="12" y1="8" x2="12" y2="12"/><line x1="12" y1="16" x2="12.01" y2="16"/></svg>
                Ensure sufficient balance before withdrawing.
            </div>

            <button type="submit" class="submit-btn">
                <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><rect x="2" y="5" width="20" height="14" rx="2"/><line x1="2" y1="10" x2="22" y2="10"/></svg>
                Withdraw Now
            </button>

        </form>

        <!-- Info strip -->
        <div class="info-strip">
            <div class="info-item">
                <div class="info-val">Instant</div>
                <div class="info-key">Processing</div>
            </div>
            <div class="info-item">
                <div class="info-val">₹0</div>
                <div class="info-key">Charges</div>
            </div>
            <div class="info-item">
                <div class="info-val">24 / 7</div>
                <div class="info-key">Available</div>
            </div>
        </div>

    </div>
</div>

<script>
    function updateDisplay(val) {
        const el = document.getElementById('atm-amount');
        if (!val || isNaN(val)) { el.textContent = '₹ —'; return; }
        el.textContent = '₹ ' + Number(val).toLocaleString('en-IN', { minimumFractionDigits: 2, maximumFractionDigits: 2 });
    }

    function setAmount(val) {
        const input = document.getElementById('amount');
        input.value = val;
        updateDisplay(val);
        document.querySelectorAll('.quick-btn').forEach(b => b.classList.remove('active'));
        event.currentTarget.classList.add('active');
    }
</script>

</body>
</html>
