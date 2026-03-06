<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>BlueVaultBank — Dashboard</title>
    <link href="https://fonts.googleapis.com/css2?family=DM+Serif+Display:ital@0;1&family=DM+Sans:wght@300;400;500;600&display=swap" rel="stylesheet">
    <style>
        :root {
            --navy: #0a0f1e;
            --deep: #0d1628;
            --panel: rgba(255,255,255,0.04);
            --border: rgba(255,255,255,0.08);
            --gold: #c9a84c;
            --gold-light: #e8c97a;
            --blue-accent: #3b82f6;
            --text-muted: rgba(255,255,255,0.45);
            --text-dim: rgba(255,255,255,0.7);
        }

        * { box-sizing: border-box; margin: 0; padding: 0; }

        body {
            background: var(--navy);
            color: #fff;
            font-family: 'DM Sans', sans-serif;
            min-height: 100vh;
            overflow-x: hidden;
        }

        /* Mesh background */
        body::before {
            content: '';
            position: fixed;
            inset: 0;
            background:
                radial-gradient(ellipse 80% 60% at 20% 10%, rgba(59,130,246,0.12) 0%, transparent 60%),
                radial-gradient(ellipse 60% 50% at 80% 80%, rgba(201,168,76,0.08) 0%, transparent 55%),
                radial-gradient(ellipse 50% 40% at 50% 50%, rgba(13,22,40,0.95) 0%, transparent 100%);
            pointer-events: none;
            z-index: 0;
        }

        /* Grid overlay */
        body::after {
            content: '';
            position: fixed;
            inset: 0;
            background-image:
                linear-gradient(rgba(255,255,255,0.02) 1px, transparent 1px),
                linear-gradient(90deg, rgba(255,255,255,0.02) 1px, transparent 1px);
            background-size: 60px 60px;
            pointer-events: none;
            z-index: 0;
        }

        .wrapper {
            position: relative;
            z-index: 1;
            max-width: 1100px;
            margin: 0 auto;
            padding: 40px 32px;
        }

        /* ── TOP NAV ── */
        .topnav {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 52px;
            animation: fadeDown 0.6s ease both;
        }

        .brand {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .brand-icon {
            width: 38px;
            height: 38px;
            background: linear-gradient(135deg, var(--gold), var(--gold-light));
            border-radius: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 18px;
            box-shadow: 0 0 20px rgba(201,168,76,0.35);
        }

        .brand-name {
            font-family: 'DM Serif Display', serif;
            font-size: 20px;
            letter-spacing: 0.02em;
            color: #fff;
        }

        .brand-name span {
            color: var(--gold);
        }

        .nav-right {
            display: flex;
            align-items: center;
            gap: 20px;
        }

        .badge {
            background: rgba(59,130,246,0.15);
            border: 1px solid rgba(59,130,246,0.3);
            color: #93c5fd;
            font-size: 11px;
            font-weight: 600;
            padding: 4px 10px;
            border-radius: 100px;
            letter-spacing: 0.08em;
            text-transform: uppercase;
        }

        .logout-btn {
            display: flex;
            align-items: center;
            gap: 6px;
            background: rgba(255,255,255,0.05);
            border: 1px solid var(--border);
            color: var(--text-dim);
            font-family: 'DM Sans', sans-serif;
            font-size: 13px;
            font-weight: 500;
            padding: 8px 16px;
            border-radius: 8px;
            text-decoration: none;
            cursor: pointer;
            transition: all 0.2s;
        }

        .logout-btn:hover {
            background: rgba(255,79,79,0.12);
            border-color: rgba(255,79,79,0.3);
            color: #fca5a5;
        }

        /* ── HERO CARD ── */
        .hero {
            display: grid;
            grid-template-columns: 1fr auto;
            gap: 24px;
            align-items: start;
            margin-bottom: 28px;
            animation: fadeUp 0.7s 0.1s ease both;
        }

        .welcome-label {
            font-size: 12px;
            font-weight: 600;
            letter-spacing: 0.14em;
            text-transform: uppercase;
            color: var(--gold);
            margin-bottom: 8px;
        }

        .welcome-name {
            font-family: 'DM Serif Display', serif;
            font-size: clamp(32px, 5vw, 48px);
            line-height: 1.1;
            margin-bottom: 6px;
        }

        .welcome-name em {
            font-style: italic;
            color: var(--gold-light);
        }

        .account-pill {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            background: var(--panel);
            border: 1px solid var(--border);
            padding: 6px 14px;
            border-radius: 100px;
            font-size: 12px;
            color: var(--text-muted);
            margin-top: 12px;
        }

        .account-pill::before {
            content: '';
            width: 6px;
            height: 6px;
            border-radius: 50%;
            background: #4ade80;
            box-shadow: 0 0 8px #4ade80;
            flex-shrink: 0;
        }

        /* ── BALANCE PANEL ── */
        .balance-card {
            background: linear-gradient(135deg, rgba(201,168,76,0.12), rgba(201,168,76,0.04));
            border: 1px solid rgba(201,168,76,0.2);
            border-radius: 20px;
            padding: 28px 32px;
            text-align: right;
            min-width: 240px;
            position: relative;
            overflow: hidden;
        }

        .balance-card::before {
            content: '₹';
            position: absolute;
            top: -20px;
            right: -10px;
            font-family: 'DM Serif Display', serif;
            font-size: 120px;
            color: rgba(201,168,76,0.06);
            pointer-events: none;
        }

        .balance-label {
            font-size: 11px;
            font-weight: 600;
            letter-spacing: 0.12em;
            text-transform: uppercase;
            color: var(--gold);
            margin-bottom: 10px;
        }

        .balance-amount {
            font-family: 'DM Serif Display', serif;
            font-size: 36px;
            line-height: 1;
            color: #fff;
            word-break: break-all;
        }

        .balance-amount .currency {
            font-size: 22px;
            opacity: 0.7;
            margin-right: 2px;
        }

        .balance-change {
            margin-top: 10px;
            font-size: 12px;
            color: #4ade80;
        }

        /* ── STATS ROW ── */
        .stats-row {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 16px;
            margin-bottom: 28px;
            animation: fadeUp 0.7s 0.2s ease both;
        }

        .stat-card {
            background: var(--panel);
            border: 1px solid var(--border);
            border-radius: 16px;
            padding: 22px 24px;
            transition: border-color 0.2s, transform 0.2s;
        }

        .stat-card:hover {
            border-color: rgba(255,255,255,0.15);
            transform: translateY(-2px);
        }

        .stat-icon {
            font-size: 22px;
            margin-bottom: 12px;
        }

        .stat-label {
            font-size: 11px;
            font-weight: 600;
            letter-spacing: 0.1em;
            text-transform: uppercase;
            color: var(--text-muted);
            margin-bottom: 6px;
        }

        .stat-value {
            font-family: 'DM Serif Display', serif;
            font-size: 24px;
            color: #fff;
        }

        .stat-sub {
            font-size: 11px;
            color: var(--text-muted);
            margin-top: 4px;
        }

        /* ── ACTION GRID ── */
        .section-label {
            font-size: 11px;
            font-weight: 600;
            letter-spacing: 0.14em;
            text-transform: uppercase;
            color: var(--text-muted);
            margin-bottom: 16px;
        }

        .actions-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 14px;
            margin-bottom: 28px;
            animation: fadeUp 0.7s 0.3s ease both;
        }

        .action-btn {
            position: relative;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            gap: 10px;
            padding: 28px 16px;
            background: var(--panel);
            border: 1px solid var(--border);
            border-radius: 18px;
            text-decoration: none;
            color: #fff;
            transition: all 0.25s cubic-bezier(0.34, 1.56, 0.64, 1);
            overflow: hidden;
            cursor: pointer;
        }

        .action-btn::after {
            content: '';
            position: absolute;
            inset: 0;
            opacity: 0;
            transition: opacity 0.25s;
            border-radius: inherit;
        }

        .action-btn.deposit::after  { background: radial-gradient(circle at 50% 120%, rgba(74,222,128,0.18), transparent 70%); }
        .action-btn.withdraw::after { background: radial-gradient(circle at 50% 120%, rgba(251,146,60,0.18), transparent 70%); }
        .action-btn.transfer::after { background: radial-gradient(circle at 50% 120%, rgba(59,130,246,0.2), transparent 70%); }
        .action-btn.history::after  { background: radial-gradient(circle at 50% 120%, rgba(201,168,76,0.18), transparent 70%); }

        .action-btn:hover {
            transform: translateY(-4px) scale(1.02);
            border-color: rgba(255,255,255,0.16);
        }

        .action-btn:hover::after { opacity: 1; }

        .action-btn.deposit:hover  { border-color: rgba(74,222,128,0.3); }
        .action-btn.withdraw:hover { border-color: rgba(251,146,60,0.3); }
        .action-btn.transfer:hover { border-color: rgba(59,130,246,0.35); }
        .action-btn.history:hover  { border-color: rgba(201,168,76,0.3); }

        .action-icon {
            font-size: 28px;
            position: relative;
            z-index: 1;
        }

        .action-label {
            font-size: 13px;
            font-weight: 500;
            position: relative;
            z-index: 1;
            letter-spacing: 0.01em;
        }

        /* ── RECENT TXN ── */
        .bottom-row {
            display: grid;
            grid-template-columns: 1fr 340px;
            gap: 20px;
            animation: fadeUp 0.7s 0.4s ease both;
        }

        .panel {
            background: var(--panel);
            border: 1px solid var(--border);
            border-radius: 20px;
            padding: 28px;
        }

        .panel-title {
            font-size: 15px;
            font-weight: 600;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }

        .panel-title a {
            font-size: 12px;
            color: var(--blue-accent);
            text-decoration: none;
            font-weight: 500;
        }

        .txn-list { display: flex; flex-direction: column; gap: 4px; }

        .txn-row {
            display: flex;
            align-items: center;
            gap: 14px;
            padding: 12px 14px;
            border-radius: 12px;
            transition: background 0.15s;
        }

        .txn-row:hover { background: rgba(255,255,255,0.04); }

        .txn-ico {
            width: 40px;
            height: 40px;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 17px;
            flex-shrink: 0;
        }

        .txn-ico.credit { background: rgba(74,222,128,0.12); }
        .txn-ico.debit  { background: rgba(251,146,60,0.12); }

        .txn-info { flex: 1; }
        .txn-name { font-size: 13px; font-weight: 500; }
        .txn-date { font-size: 11px; color: var(--text-muted); margin-top: 2px; }

        .txn-amount { font-size: 14px; font-weight: 600; }
        .txn-amount.credit { color: #4ade80; }
        .txn-amount.debit  { color: #fb923c; }

        /* Quick tips panel */
        .tips-panel .tip {
            display: flex;
            align-items: flex-start;
            gap: 12px;
            padding: 14px 0;
            border-bottom: 1px solid var(--border);
        }

        .tips-panel .tip:last-child { border-bottom: none; }

        .tip-icon {
            font-size: 20px;
            flex-shrink: 0;
            margin-top: 2px;
        }

        .tip-title { font-size: 13px; font-weight: 600; margin-bottom: 3px; }
        .tip-desc  { font-size: 12px; color: var(--text-muted); line-height: 1.5; }

        /* ── ANIMATIONS ── */
        @keyframes fadeDown {
            from { opacity: 0; transform: translateY(-16px); }
            to   { opacity: 1; transform: translateY(0); }
        }

        @keyframes fadeUp {
            from { opacity: 0; transform: translateY(20px); }
            to   { opacity: 1; transform: translateY(0); }
        }

        /* Counter animation for balance */
        .balance-amount {
            counter-reset: balance;
        }

        /* ── RESPONSIVE ── */
        @media (max-width: 800px) {
            .hero { grid-template-columns: 1fr; }
            .balance-card { text-align: left; }
            .stats-row { grid-template-columns: 1fr 1fr; }
            .actions-grid { grid-template-columns: repeat(2, 1fr); }
            .bottom-row { grid-template-columns: 1fr; }
        }

        @media (max-width: 500px) {
            .wrapper { padding: 24px 16px; }
            .stats-row { grid-template-columns: 1fr; }
        }
    </style>
</head>
<body>

<div class="wrapper">

    <!-- NAV -->
    <nav class="topnav">
        <div class="brand">
            <div class="brand-icon">🔷</div>
            <div class="brand-name">Blue<span>Vault</span></div>
        </div>
        <div class="nav-right">
            <div class="badge">● Secure Session</div>
            <a href="LogoutServlet" class="logout-btn">
                <svg width="13" height="13" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2"><path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4"/><polyline points="16 17 21 12 16 7"/><line x1="21" y1="12" x2="9" y2="12"/></svg>
                Sign Out
            </a>
        </div>
    </nav>

    <!-- HERO -->
    <div class="hero">
        <div>
            <div class="welcome-label">Good morning</div>
            <div class="welcome-name">Hello, <em>${name}</em></div>
            <div class="welcome-name" style="font-size:clamp(18px,3vw,26px); color: rgba(255,255,255,0.5); margin-top:4px;">Here's your financial overview.</div>
            <div class="account-pill">
                Acct&nbsp;&nbsp;${account}
            </div>
        </div>

        <div class="balance-card">
            <div class="balance-label">Available Balance</div>
            <div class="balance-amount">
                <span class="currency">₹</span><span id="bal">${balance}</span>
            </div>
            <div class="balance-change">↑ Updated just now</div>
        </div>
    </div>

    <!-- STATS -->
    <div class="stats-row">
        <div class="stat-card">
            <div class="stat-icon">📥</div>
            <div class="stat-label">Total Deposits</div>
            <div class="stat-value">—</div>
            <div class="stat-sub">This month</div>
        </div>
        <div class="stat-card">
            <div class="stat-icon">📤</div>
            <div class="stat-label">Total Withdrawals</div>
            <div class="stat-value">—</div>
            <div class="stat-sub">This month</div>
        </div>
        <div class="stat-card">
            <div class="stat-icon">🔄</div>
            <div class="stat-label">Transfers Sent</div>
            <div class="stat-value">—</div>
            <div class="stat-sub">This month</div>
        </div>
    </div>

    <!-- ACTIONS -->
    <div class="section-label">Quick Actions</div>
    <div class="actions-grid">
        <a href="deposit.jsp" class="action-btn deposit">
            <div class="action-icon">💳</div>
            <div class="action-label">Deposit</div>
        </a>
        <a href="withdraw.jsp" class="action-btn withdraw">
            <div class="action-icon">🏧</div>
            <div class="action-label">Withdraw</div>
        </a>
        <a href="transfer.jsp" class="action-btn transfer">
            <div class="action-icon">↗️</div>
            <div class="action-label">Transfer</div>
        </a>
        <a href="TransactionHistoryServlet" class="action-btn history">
            <div class="action-icon">📊</div>
            <div class="action-label">History</div>
        </a>
    </div>

    <!-- BOTTOM ROW -->
    <div class="bottom-row">

        <!-- Recent Transactions -->
        <div class="panel">
            <div class="panel-title">
                Recent Transactions
                <a href="TransactionHistoryServlet">View all →</a>
            </div>
            <div class="txn-list">
                <div class="txn-row">
                    <div class="txn-ico credit">⬇️</div>
                    <div class="txn-info">
                        <div class="txn-name">Salary Credit</div>
                        <div class="txn-date">Today, 09:00 AM</div>
                    </div>
                    <div class="txn-amount credit">+₹52,000</div>
                </div>
                <div class="txn-row">
                    <div class="txn-ico debit">⬆️</div>
                    <div class="txn-info">
                        <div class="txn-name">Electricity Bill</div>
                        <div class="txn-date">Yesterday, 02:15 PM</div>
                    </div>
                    <div class="txn-amount debit">−₹1,450</div>
                </div>
                <div class="txn-row">
                    <div class="txn-ico credit">⬇️</div>
                    <div class="txn-info">
                        <div class="txn-name">UPI Transfer Received</div>
                        <div class="txn-date">24 Feb, 11:30 AM</div>
                    </div>
                    <div class="txn-amount credit">+₹8,000</div>
                </div>
                <div class="txn-row">
                    <div class="txn-ico debit">⬆️</div>
                    <div class="txn-info">
                        <div class="txn-name">Online Shopping</div>
                        <div class="txn-date">23 Feb, 06:45 PM</div>
                    </div>
                    <div class="txn-amount debit">−₹3,299</div>
                </div>
                <div class="txn-row">
                    <div class="txn-ico debit">⬆️</div>
                    <div class="txn-info">
                        <div class="txn-name">Mobile Recharge</div>
                        <div class="txn-date">22 Feb, 10:00 AM</div>
                    </div>
                    <div class="txn-amount debit">−₹599</div>
                </div>
            </div>
        </div>

        <!-- Tips -->
        <div class="panel tips-panel">
            <div class="panel-title">Account Highlights</div>
            <div class="tip">
                <div class="tip-icon">🔒</div>
                <div>
                    <div class="tip-title">End-to-End Secured</div>
                    <div class="tip-desc">All transactions are protected with 256-bit encryption.</div>
                </div>
            </div>
            <div class="tip">
                <div class="tip-icon">💡</div>
                <div>
                    <div class="tip-title">Instant Transfers</div>
                    <div class="tip-desc">Transfer funds in real time via IMPS & UPI — 24/7.</div>
                </div>
            </div>
            <div class="tip">
                <div class="tip-icon">📱</div>
                <div>
                    <div class="tip-title">Mobile Banking</div>
                    <div class="tip-desc">Download our app to manage your account on the go.</div>
                </div>
            </div>
        </div>

    </div>

</div>

</body>
</html>
