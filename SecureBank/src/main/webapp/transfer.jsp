<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>BlueVaultBank — Transfer Money</title>
    <link href="https://fonts.googleapis.com/css2?family=DM+Serif+Display:ital@0;1&family=DM+Sans:wght@300;400;500;600&display=swap" rel="stylesheet">
    <style>
        :root {
            --navy: #0a0f1e;
            --panel: rgba(255,255,255,0.04);
            --border: rgba(255,255,255,0.08);
            --border-focus: rgba(99,179,237,0.55);
            --blue: #3b82f6;
            --blue-light: #93c5fd;
            --blue-dim: rgba(59,130,246,0.1);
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
                radial-gradient(ellipse 70% 60% at 85% 15%, rgba(59,130,246,0.11) 0%, transparent 60%),
                radial-gradient(ellipse 60% 55% at 10% 75%, rgba(201,168,76,0.07) 0%, transparent 55%),
                radial-gradient(ellipse 50% 50% at 50% 50%, rgba(99,179,237,0.04) 0%, transparent 60%);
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
            animation: drift 14s ease-in-out infinite alternate;
        }
        .orb-1 { width: 380px; height: 380px; background: rgba(59,130,246,0.07); top: -120px; right: -100px; }
        .orb-2 { width: 300px; height: 300px; background: rgba(201,168,76,0.05); bottom: -80px; left: -80px; animation-delay: -6s; }

        @keyframes drift {
            from { transform: translate(0,0) scale(1); }
            to   { transform: translate(22px,14px) scale(1.07); }
        }

        /* ── PAGE ── */
        .page {
            position: relative; z-index: 1;
            width: 100%; max-width: 520px;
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
            color: var(--blue-light); margin-bottom: 8px;
        }

        .card-title {
            font-family: 'DM Serif Display', serif;
            font-size: 30px; line-height: 1.15; margin-bottom: 6px;
        }

        .card-sub { font-size: 13px; color: var(--text-muted); margin-bottom: 32px; }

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

        /* ── TRANSFER VISUAL ── */
        .transfer-flow {
            display: flex;
            align-items: center;
            gap: 10px;
            margin-bottom: 28px;
            padding: 16px 18px;
            background: var(--blue-dim);
            border: 1px solid rgba(59,130,246,0.18);
            border-radius: 14px;
        }

        .flow-node {
            flex: 1;
            text-align: center;
        }

        .flow-avatar {
            width: 46px; height: 46px;
            border-radius: 50%;
            display: flex; align-items: center; justify-content: center;
            font-size: 20px; margin: 0 auto 6px;
        }

        .flow-avatar.sender   { background: rgba(59,130,246,0.18); border: 1.5px solid rgba(59,130,246,0.35); }
        .flow-avatar.receiver { background: rgba(74,222,128,0.12); border: 1.5px solid rgba(74,222,128,0.3); }

        .flow-label { font-size: 11px; color: var(--text-muted); font-weight: 500; }
        .flow-name  { font-size: 13px; font-weight: 600; margin-top: 2px; }

        .flow-arrow {
            display: flex; flex-direction: column; align-items: center; gap: 4px;
            flex-shrink: 0;
        }

        .arrow-line {
            width: 60px; height: 2px;
            background: linear-gradient(90deg, rgba(59,130,246,0.4), rgba(74,222,128,0.4));
            position: relative;
        }

        .arrow-line::after {
            content: '';
            position: absolute; right: -1px; top: 50%;
            transform: translateY(-50%);
            border: 5px solid transparent;
            border-left-color: rgba(74,222,128,0.5);
        }

        .arrow-amount {
            font-size: 11px; font-weight: 600;
            color: var(--blue-light);
            white-space: nowrap;
        }

        /* Fields */
        .field { margin-bottom: 16px; }

        .field-label {
            display: block; font-size: 11px; font-weight: 600;
            letter-spacing: 0.1em; text-transform: uppercase;
            color: var(--text-muted); margin-bottom: 7px;
        }

        .field-wrap { position: relative; }

        .field-icon {
            position: absolute; left: 13px; top: 50%;
            transform: translateY(-50%);
            font-size: 14px; pointer-events: none; opacity: 0.45;
        }

        .field-wrap input {
            width: 100%;
            padding: 13px 13px 13px 40px;
            background: rgba(255,255,255,0.05);
            border: 1px solid var(--border);
            border-radius: 10px;
            color: #fff; font-family: 'DM Sans', sans-serif;
            font-size: 14px; outline: none;
            transition: border-color 0.2s, background 0.2s, box-shadow 0.2s;
        }

        .field-wrap input::placeholder { color: rgba(255,255,255,0.22); }

        .field-wrap input:focus {
            border-color: var(--border-focus);
            background: rgba(59,130,246,0.05);
            box-shadow: 0 0 0 3px rgba(59,130,246,0.1);
        }

        /* Amount field */
        .amount-prefix {
            position: absolute; left: 13px; top: 50%;
            transform: translateY(-50%);
            font-family: 'DM Serif Display', serif;
            font-size: 18px; color: var(--blue-light);
            pointer-events: none; line-height: 1;
        }

        input.amount-input {
            font-family: 'DM Serif Display', serif !important;
            font-size: 26px !important;
            padding: 14px 14px 14px 32px !important;
            -moz-appearance: textfield;
        }

        input.amount-input::-webkit-outer-spin-button,
        input.amount-input::-webkit-inner-spin-button { -webkit-appearance: none; }

        input.amount-input::placeholder {
            font-family: 'DM Sans', sans-serif !important;
            font-size: 14px !important;
        }

        /* Submit */
        .submit-btn {
            width: 100%; padding: 15px;
            background: linear-gradient(135deg, #2563eb, #3b82f6);
            border: none; border-radius: 12px;
            color: #fff; font-family: 'DM Sans', sans-serif;
            font-size: 15px; font-weight: 700; letter-spacing: 0.03em;
            cursor: pointer; margin-top: 6px;
            transition: all 0.25s cubic-bezier(0.34, 1.56, 0.64, 1);
            box-shadow: 0 4px 20px rgba(59,130,246,0.28);
            display: flex; align-items: center; justify-content: center; gap: 8px;
        }

        .submit-btn:hover {
            transform: translateY(-2px) scale(1.01);
            box-shadow: 0 8px 30px rgba(59,130,246,0.42);
        }

        .submit-btn:active { transform: scale(0.98); }

        /* Info strip */
        .info-strip {
            display: flex; gap: 8px; margin-top: 20px;
        }

        .info-item {
            flex: 1; background: var(--panel);
            border: 1px solid var(--border);
            border-radius: 10px; padding: 10px 12px; text-align: center;
        }

        .info-val { font-size: 12px; font-weight: 600; color: var(--blue-light); margin-bottom: 3px; }
        .info-key { font-size: 10px; color: var(--text-muted); letter-spacing: 0.06em; text-transform: uppercase; }

        /* Responsive */
        @media (max-width: 500px) {
            .page { padding: 16px; }
            .card { padding: 28px 20px; }
            .transfer-flow { flex-direction: column; gap: 8px; }
            .arrow-line { width: 2px; height: 30px; background: linear-gradient(180deg, rgba(59,130,246,0.4), rgba(74,222,128,0.4)); }
            .arrow-line::after { border: 5px solid transparent; border-top-color: rgba(74,222,128,0.5); right: 50%; bottom: -1px; top: auto; transform: translateX(50%); }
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

        <div class="card-eyebrow">Instant Transfer</div>
        <div class="card-title">Send money securely</div>
        <div class="card-sub">Transfers are processed in real time — 24 / 7.</div>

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

        <!-- Transfer flow visual -->
        <div class="transfer-flow">
            <div class="flow-node">
                <div class="flow-avatar sender">🏦</div>
                <div class="flow-label">From</div>
                <div class="flow-name">Your Account</div>
            </div>
            <div class="flow-arrow">
                <div class="arrow-line"></div>
                <div class="arrow-amount" id="flow-amount">₹ —</div>
            </div>
            <div class="flow-node">
                <div class="flow-avatar receiver">👤</div>
                <div class="flow-label">To</div>
                <div class="flow-name" id="flow-receiver">Recipient</div>
            </div>
        </div>

        <form action="TransferServlet" method="post">

            <div class="field">
                <label class="field-label" for="receiver">Receiver Account Number</label>
                <div class="field-wrap">
                    <span class="field-icon">🔢</span>
                    <input type="text" id="receiver" name="receiver"
                           placeholder="e.g. 4829301827" required
                           oninput="document.getElementById('flow-receiver').textContent = this.value || 'Recipient'">
                </div>
            </div>

            <div class="field">
                <label class="field-label" for="amount">Amount</label>
                <div class="field-wrap">
                    <span class="amount-prefix">₹</span>
                    <input type="number" id="amount" name="amount"
                           class="amount-input" step="0.01" min="1"
                           placeholder="0.00" required
                           oninput="updateAmount(this.value)">
                </div>
            </div>

            <button type="submit" class="submit-btn">
                <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><line x1="22" y1="2" x2="11" y2="13"/><polygon points="22 2 15 22 11 13 2 9 22 2"/></svg>
                Send Transfer
            </button>

        </form>

        <!-- Info strip -->
        <div class="info-strip">
            <div class="info-item">
                <div class="info-val">IMPS</div>
                <div class="info-key">Network</div>
            </div>
            <div class="info-item">
                <div class="info-val">Instant</div>
                <div class="info-key">Processing</div>
            </div>
            <div class="info-item">
                <div class="info-val">₹0</div>
                <div class="info-key">Charges</div>
            </div>
            <div class="info-item">
                <div class="info-val">256-bit</div>
                <div class="info-key">Encrypted</div>
            </div>
        </div>

    </div>
</div>

<script>
    function updateAmount(val) {
        const el = document.getElementById('flow-amount');
        if (!val || isNaN(val)) { el.textContent = '₹ —'; return; }
        el.textContent = '₹ ' + Number(val).toLocaleString('en-IN', { minimumFractionDigits: 2, maximumFractionDigits: 2 });
    }
</script>

</body>
</html>
