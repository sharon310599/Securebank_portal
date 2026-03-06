<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>BlueVaultBank — Deposit</title>
    <link href="https://fonts.googleapis.com/css2?family=DM+Serif+Display:ital@0;1&family=DM+Sans:wght@300;400;500;600&display=swap" rel="stylesheet">
    <style>
        :root {
            --navy: #0a0f1e;
            --panel: rgba(255,255,255,0.04);
            --border: rgba(255,255,255,0.08);
            --border-focus: rgba(74,222,128,0.5);
            --green: #4ade80;
            --green-dim: rgba(74,222,128,0.12);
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
            position: fixed;
            inset: 0;
            background:
                radial-gradient(ellipse 65% 65% at 10% 50%, rgba(74,222,128,0.08) 0%, transparent 60%),
                radial-gradient(ellipse 55% 55% at 90% 20%, rgba(59,130,246,0.07) 0%, transparent 55%),
                radial-gradient(ellipse 50% 50% at 80% 90%, rgba(201,168,76,0.06) 0%, transparent 55%);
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
            position: fixed;
            border-radius: 50%;
            filter: blur(90px);
            pointer-events: none;
            animation: drift 14s ease-in-out infinite alternate;
        }
        .orb-1 { width: 350px; height: 350px; background: rgba(74,222,128,0.06); top: -100px; left: -100px; }
        .orb-2 { width: 280px; height: 280px; background: rgba(59,130,246,0.05); bottom: -80px; right: -80px; animation-delay: -6s; }

        @keyframes drift {
            from { transform: translate(0,0) scale(1); }
            to   { transform: translate(25px,15px) scale(1.06); }
        }

        /* ── PAGE ── */
        .page {
            position: relative;
            z-index: 1;
            width: 100%;
            max-width: 480px;
            padding: 24px;
            animation: fadeUp 0.65s ease both;
        }

        @keyframes fadeUp {
            from { opacity: 0; transform: translateY(22px); }
            to   { opacity: 1; transform: translateY(0); }
        }

        /* ── TOPBAR ── */
        .topbar {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 32px;
        }

        .brand {
            display: flex;
            align-items: center;
            gap: 10px;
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

        .back-btn {
            display: flex;
            align-items: center;
            gap: 6px;
            background: var(--panel);
            border: 1px solid var(--border);
            color: var(--text-dim);
            font-family: 'DM Sans', sans-serif;
            font-size: 12px;
            font-weight: 500;
            padding: 7px 14px;
            border-radius: 8px;
            text-decoration: none;
            transition: all 0.2s;
        }

        .back-btn:hover {
            border-color: rgba(255,255,255,0.15);
            color: #fff;
            background: rgba(255,255,255,0.07);
        }

        /* ── CARD ── */
        .card {
            background: rgba(255,255,255,0.03);
            border: 1px solid var(--border);
            border-radius: 24px;
            padding: 40px 36px;
            backdrop-filter: blur(20px);
        }

        .card-eyebrow {
            font-size: 11px;
            font-weight: 600;
            letter-spacing: 0.15em;
            text-transform: uppercase;
            color: var(--green);
            margin-bottom: 8px;
        }

        .card-title {
            font-family: 'DM Serif Display', serif;
            font-size: 30px;
            line-height: 1.15;
            margin-bottom: 6px;
        }

        .card-sub {
            font-size: 13px;
            color: var(--text-muted);
            margin-bottom: 32px;
        }

        /* Quick amounts */
        .quick-label {
            font-size: 11px;
            font-weight: 600;
            letter-spacing: 0.1em;
            text-transform: uppercase;
            color: var(--text-muted);
            margin-bottom: 10px;
        }

        .quick-amounts {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 8px;
            margin-bottom: 20px;
        }

        .quick-btn {
            background: var(--green-dim);
            border: 1px solid rgba(74,222,128,0.18);
            border-radius: 9px;
            padding: 9px 6px;
            text-align: center;
            font-family: 'DM Sans', sans-serif;
            font-size: 13px;
            font-weight: 600;
            color: var(--green);
            cursor: pointer;
            transition: all 0.18s;
        }

        .quick-btn:hover, .quick-btn.active {
            background: rgba(74,222,128,0.22);
            border-color: rgba(74,222,128,0.4);
            transform: translateY(-1px);
        }

        /* Amount input */
        .field {
            margin-bottom: 20px;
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

        .field-prefix {
            position: absolute;
            left: 16px;
            top: 50%;
            transform: translateY(-50%);
            font-family: 'DM Serif Display', serif;
            font-size: 20px;
            color: var(--green);
            pointer-events: none;
            line-height: 1;
        }

        .field-wrap input[type="number"] {
            width: 100%;
            padding: 16px 16px 16px 40px;
            background: rgba(74,222,128,0.04);
            border: 1px solid rgba(74,222,128,0.2);
            border-radius: 12px;
            color: #fff;
            font-family: 'DM Serif Display', serif;
            font-size: 28px;
            outline: none;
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
            background: rgba(74,222,128,0.06);
            box-shadow: 0 0 0 3px rgba(74,222,128,0.1);
        }

        /* Submit */
        .submit-btn {
            width: 100%;
            padding: 15px;
            background: linear-gradient(135deg, #22c55e, #4ade80);
            border: none;
            border-radius: 12px;
            color: #071a0e;
            font-family: 'DM Sans', sans-serif;
            font-size: 15px;
            font-weight: 700;
            letter-spacing: 0.03em;
            cursor: pointer;
            transition: all 0.25s cubic-bezier(0.34, 1.56, 0.64, 1);
            box-shadow: 0 4px 20px rgba(74,222,128,0.25);
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
        }

        .submit-btn:hover {
            transform: translateY(-2px) scale(1.01);
            box-shadow: 0 8px 30px rgba(74,222,128,0.38);
        }

        .submit-btn:active { transform: scale(0.98); }

        /* Message */
        .message-box {
            margin-top: 20px;
            display: flex;
            align-items: center;
            gap: 10px;
            padding: 14px 16px;
            border-radius: 12px;
            font-size: 13px;
            font-weight: 500;
            animation: fadeUp 0.4s ease both;
        }

        .message-box.success {
            background: rgba(74,222,128,0.1);
            border: 1px solid rgba(74,222,128,0.25);
            color: #86efac;
        }

        .message-box.error {
            background: rgba(239,68,68,0.1);
            border: 1px solid rgba(239,68,68,0.25);
            color: #fca5a5;
        }

        /* Info strip */
        .info-strip {
            display: flex;
            gap: 8px;
            margin-top: 20px;
        }

        .info-item {
            flex: 1;
            background: var(--panel);
            border: 1px solid var(--border);
            border-radius: 10px;
            padding: 10px 12px;
            text-align: center;
        }

        .info-item .info-val {
            font-size: 12px;
            font-weight: 600;
            color: var(--green);
            margin-bottom: 3px;
        }

        .info-item .info-key {
            font-size: 10px;
            color: var(--text-muted);
            letter-spacing: 0.06em;
            text-transform: uppercase;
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
        <div class="card-eyebrow">Deposit Funds</div>
        <div class="card-title">Add money to<br>your account</div>
        <div class="card-sub">Deposits are reflected instantly in your balance.</div>

        <!-- Quick amounts -->
        <div class="quick-label">Quick Select</div>
        <div class="quick-amounts">
            <button type="button" class="quick-btn" onclick="setAmount(1000)">₹1K</button>
            <button type="button" class="quick-btn" onclick="setAmount(5000)">₹5K</button>
            <button type="button" class="quick-btn" onclick="setAmount(10000)">₹10K</button>
            <button type="button" class="quick-btn" onclick="setAmount(50000)">₹50K</button>
        </div>

        <form action="DepositServlet" method="post">
            <div class="field">
                <label class="field-label" for="amount">Amount</label>
                <div class="field-wrap">
                    <span class="field-prefix">₹</span>
                    <input type="number" id="amount" name="amount" step="0.01" min="1" placeholder="0.00" required>
                </div>
            </div>

            <button type="submit" class="submit-btn">
                <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><line x1="12" y1="5" x2="12" y2="19"/><polyline points="19 12 12 19 5 12"/></svg>
                Deposit Now
            </button>
        </form>

        <!-- JSTL Message -->
        <c:if test="${not empty message}">
            <div class="message-box success">
                <span>✅</span>
                ${message}
            </div>
        </c:if>

        <!-- Info strip -->
        <div class="info-strip">
            <div class="info-item">
                <div class="info-val">Instant</div>
                <div class="info-key">Processing</div>
            </div>
            <div class="info-item">
                <div class="info-val">₹0</div>
                <div class="info-key">Fees</div>
            </div>
            <div class="info-item">
                <div class="info-val">256-bit</div>
                <div class="info-key">Encrypted</div>
            </div>
        </div>
    </div>

</div>

<script>
    function setAmount(val) {
        document.getElementById('amount').value = val;
        document.querySelectorAll('.quick-btn').forEach(b => b.classList.remove('active'));
        event.currentTarget.classList.add('active');
    }
</script>

</body>
</html>
