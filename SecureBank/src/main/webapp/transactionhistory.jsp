<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, com.securebank.DBConnection" %>
<%
    // ── Session Check ──
    HttpSession userSession = request.getSession(false);
    if (userSession == null || userSession.getAttribute("account") == null) {
        response.sendRedirect("login.html");
        return;
    }
    String account = (String) userSession.getAttribute("account");

    // ── DB Query ──
    Connection con = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    double totalCredits = 0, totalDebits = 0;
    int txnCount = 0;
    StringBuilder rows = new StringBuilder();

    try {
        con = DBConnection.getConnection();
        ps = con.prepareStatement(
            "SELECT * FROM transactions WHERE sender_account=? OR receiver_account=? ORDER BY txn_date DESC"
        );
        ps.setString(1, account);
        ps.setString(2, account);
        rs = ps.executeQuery();

        boolean hasData = false;
        while (rs.next()) {
            hasData = true;
            txnCount++;
            String sender   = rs.getString("sender_account");
            String receiver = rs.getString("receiver_account");
            double amount   = rs.getDouble("amount");
            String type     = rs.getString("txn_type");
            String date     = rs.getTimestamp("txn_date").toString();

            boolean isCredit = !sender.equals(account);
            if (isCredit) totalCredits += amount;
            else          totalDebits  += amount;

            // type badge CSS class
            String typeClass = type != null ? type.toLowerCase() : "";

            // amount display
            String amtSign  = isCredit ? "+" : "−";
            String amtClass = isCredit ? "credit" : "debit";

            // split date and time
            String[] dateParts = date.split(" ");
            String dateOnly = dateParts.length > 0 ? dateParts[0] : date;
            String timeOnly = dateParts.length > 1 ? dateParts[1] : "";

            rows.append("<tr data-search='")
                .append((sender + receiver + amount + type + date).toLowerCase())
                .append("' data-type='").append(type != null ? type.toUpperCase() : "").append("'>")
                .append("<td><span class='mono'>").append(sender).append("</span></td>")
                .append("<td><span class='mono'>").append(receiver).append("</span></td>")
                .append("<td><span class='amount ").append(amtClass).append("'>")
                    .append(amtSign).append(" Rs. ").append(String.format("%.2f", amount))
                .append("</span></td>")
                .append("<td><span class='type-badge ").append(typeClass).append("'>").append(type).append("</span></td>")
                .append("<td class='date-cell hide-sm'>")
                    .append(dateOnly)
                    .append("<span class='time'>").append(timeOnly).append("</span>")
                .append("</td>")
                .append("</tr>");
        }

        if (!hasData) {
            rows.append("<tr class='empty-row'><td colspan='5'>")
                .append("<div class='empty-icon'>📭</div>")
                .append("<div class='empty-text'>No Transactions Found</div>")
                .append("<div class='empty-sub'>Your transaction history will appear here.</div>")
                .append("</td></tr>");
        }

    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        if (rs  != null) try { rs.close();  } catch(Exception ignored){}
        if (ps  != null) try { ps.close();  } catch(Exception ignored){}
        if (con != null) try { con.close(); } catch(Exception ignored){}
    }

    double netFlow = totalCredits - totalDebits;
    String netSign  = netFlow >= 0 ? "+" : "−";
    String netColor = netFlow >= 0 ? "#00c896" : "#ff4e6a";
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Transaction History — SecureBank</title>
  <link href="https://fonts.googleapis.com/css2?family=DM+Serif+Display:ital@0;1&family=DM+Mono:wght@400;500&family=DM+Sans:wght@300;400;500;600&display=swap" rel="stylesheet"/>
  <style>
    :root {
      --bg: #0a0d12;
      --surface: #111620;
      --surface-2: #181e2b;
      --border: #1f2b40;
      --accent: #00c896;
      --accent-dim: rgba(0,200,150,0.12);
      --accent-2: #3b7fff;
      --text: #e8edf5;
      --text-muted: #6b7a95;
      --text-dim: #3d4d65;
      --danger: #ff4e6a;
      --warning: #f0b429;
    }

    *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }

    body {
      background: var(--bg);
      color: var(--text);
      font-family: 'DM Sans', sans-serif;
      min-height: 100vh;
      overflow-x: hidden;
    }

    body::before {
      content: '';
      position: fixed; inset: 0;
      background-image:
        linear-gradient(rgba(0,200,150,0.03) 1px, transparent 1px),
        linear-gradient(90deg, rgba(0,200,150,0.03) 1px, transparent 1px);
      background-size: 40px 40px;
      pointer-events: none;
      z-index: 0;
    }

    header {
      position: sticky; top: 0; z-index: 100;
      display: flex; align-items: center; justify-content: space-between;
      padding: 0 2.5rem; height: 64px;
      background: rgba(10,13,18,0.85);
      backdrop-filter: blur(16px);
      border-bottom: 1px solid var(--border);
    }

    .logo {
      font-family: 'DM Serif Display', serif;
      font-size: 1.35rem; letter-spacing: -0.02em;
      color: var(--text);
      display: flex; align-items: center; gap: 10px;
    }

    .logo-dot {
      width: 8px; height: 8px;
      background: var(--accent);
      border-radius: 50%;
      box-shadow: 0 0 10px var(--accent);
      animation: pulse 2s ease-in-out infinite;
    }

    @keyframes pulse {
      0%,100% { opacity:1; transform:scale(1); }
      50%      { opacity:0.5; transform:scale(0.8); }
    }

    .nav-right { display: flex; align-items: center; gap: 1rem; }

    .badge {
      font-family: 'DM Mono', monospace;
      font-size: 0.7rem; padding: 3px 10px;
      border-radius: 20px;
      border: 1px solid var(--border);
      color: var(--text-muted);
      background: var(--surface);
      letter-spacing: 0.08em;
    }

    .btn-back {
      display: flex; align-items: center; gap: 6px;
      font-size: 0.8rem; color: var(--text-muted);
      text-decoration: none;
      padding: 6px 14px;
      border: 1px solid var(--border);
      border-radius: 8px;
      background: var(--surface);
      transition: all 0.2s; font-weight: 500;
    }
    .btn-back:hover {
      color: var(--accent);
      border-color: var(--accent);
      background: var(--accent-dim);
    }

    main {
      position: relative; z-index: 1;
      max-width: 1100px;
      margin: 0 auto;
      padding: 3rem 2rem 5rem;
    }

    .page-header { margin-bottom: 2.5rem; animation: fadeUp 0.5s ease both; }

    .page-header h1 {
      font-family: 'DM Serif Display', serif;
      font-size: 2.4rem; letter-spacing: -0.03em;
      font-style: italic; line-height: 1.1;
    }

    .page-header p { margin-top: 0.5rem; color: var(--text-muted); font-size: 0.9rem; }

    .stats-row {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
      gap: 1rem; margin-bottom: 2rem;
      animation: fadeUp 0.5s 0.1s ease both;
    }

    .stat-card {
      background: var(--surface);
      border: 1px solid var(--border);
      border-radius: 14px;
      padding: 1.2rem 1.4rem;
      position: relative; overflow: hidden;
    }

    .stat-card::after {
      content: ''; position: absolute;
      top: 0; left: 0;
      width: 3px; height: 100%;
      border-radius: 3px 0 0 3px;
    }

    .stat-card.green::after  { background: var(--accent); }
    .stat-card.blue::after   { background: var(--accent-2); }
    .stat-card.red::after    { background: var(--danger); }
    .stat-card.yellow::after { background: var(--warning); }

    .stat-label {
      font-size: 0.72rem; text-transform: uppercase;
      letter-spacing: 0.1em; color: var(--text-muted);
      margin-bottom: 0.5rem;
    }

    .stat-value {
      font-family: 'DM Mono', monospace;
      font-size: 1.4rem; font-weight: 500;
    }

    .filter-bar {
      display: flex; align-items: center; gap: 0.75rem;
      flex-wrap: wrap; margin-bottom: 1.5rem;
      animation: fadeUp 0.5s 0.15s ease both;
    }

    .search-wrap { position: relative; flex: 1; min-width: 200px; }

    .search-icon {
      position: absolute; left: 12px; top: 50%;
      transform: translateY(-50%);
      color: var(--text-dim); font-size: 14px;
      pointer-events: none;
    }

    .filter-input {
      width: 100%;
      background: var(--surface);
      border: 1px solid var(--border);
      border-radius: 10px;
      padding: 9px 14px 9px 38px;
      color: var(--text); font-size: 0.875rem;
      outline: none; transition: border 0.2s;
      font-family: 'DM Sans', sans-serif;
    }
    .filter-input:focus { border-color: var(--accent); }

    .filter-select {
      background: var(--surface);
      border: 1px solid var(--border);
      border-radius: 10px; padding: 9px 14px;
      color: var(--text); font-size: 0.875rem;
      outline: none; cursor: pointer;
      font-family: 'DM Sans', sans-serif;
      transition: border 0.2s;
    }
    .filter-select:focus { border-color: var(--accent); }

    .table-wrap {
      background: var(--surface);
      border: 1px solid var(--border);
      border-radius: 16px; overflow: hidden;
      animation: fadeUp 0.5s 0.2s ease both;
    }

    .table-top {
      display: flex; align-items: center; justify-content: space-between;
      padding: 1rem 1.5rem;
      border-bottom: 1px solid var(--border);
    }

    .table-title {
      font-size: 0.8rem; text-transform: uppercase;
      letter-spacing: 0.1em; color: var(--text-muted);
    }

    .row-count {
      font-family: 'DM Mono', monospace;
      font-size: 0.75rem; color: var(--text-dim);
    }

    table { width: 100%; border-collapse: collapse; }

    thead th {
      text-align: left; padding: 0.9rem 1.5rem;
      font-size: 0.72rem; text-transform: uppercase;
      letter-spacing: 0.1em; color: var(--text-muted);
      background: var(--surface-2); font-weight: 500;
      border-bottom: 1px solid var(--border);
    }

    tbody tr {
      border-bottom: 1px solid var(--border);
      transition: background 0.15s;
    }
    tbody tr:last-child { border-bottom: none; }
    tbody tr:hover { background: rgba(255,255,255,0.025); }

    td { padding: 1rem 1.5rem; font-size: 0.875rem; vertical-align: middle; }

    .mono { font-family: 'DM Mono', monospace; font-size: 0.82rem; color: var(--text-muted); }

    .amount { font-family: 'DM Mono', monospace; font-weight: 500; font-size: 0.95rem; }
    .amount.credit { color: var(--accent); }
    .amount.debit  { color: var(--danger); }

    .type-badge {
      display: inline-flex; align-items: center;
      padding: 3px 10px; border-radius: 20px;
      font-size: 0.72rem; font-weight: 600;
      letter-spacing: 0.06em; text-transform: uppercase;
    }
    .type-badge.transfer   { background: rgba(59,127,255,0.15); color: #7aaeff; border: 1px solid rgba(59,127,255,0.3); }
    .type-badge.deposit    { background: rgba(0,200,150,0.12);  color: var(--accent); border: 1px solid rgba(0,200,150,0.3); }
    .type-badge.withdrawal { background: rgba(255,78,106,0.12); color: #ff7a90; border: 1px solid rgba(255,78,106,0.3); }
    .type-badge.payment    { background: rgba(240,180,41,0.12); color: var(--warning); border: 1px solid rgba(240,180,41,0.3); }

    .date-cell { color: var(--text-muted); font-size: 0.82rem; }
    .date-cell .time {
      display: block; font-size: 0.72rem;
      color: var(--text-dim); margin-top: 2px;
      font-family: 'DM Mono', monospace;
    }

    .empty-row td { text-align: center; padding: 4rem; color: var(--text-muted); }
    .empty-icon { font-size: 2.5rem; margin-bottom: 0.75rem; opacity: 0.4; }
    .empty-text { font-size: 0.95rem; }
    .empty-sub  { font-size: 0.8rem; color: var(--text-dim); margin-top: 0.3rem; }

    @keyframes fadeUp {
      from { opacity: 0; transform: translateY(16px); }
      to   { opacity: 1; transform: translateY(0); }
    }

    @media (max-width: 700px) {
      header { padding: 0 1rem; }
      main { padding: 1.5rem 1rem 4rem; }
      .page-header h1 { font-size: 1.7rem; }
      td, thead th { padding: 0.75rem 1rem; }
      .hide-sm { display: none; }
    }
  </style>
</head>
<body>

  <header>
    <div class="logo">
      <div class="logo-dot"></div>
      SecureBank
    </div>
    <div class="nav-right">
      <span class="badge"><%= account %></span>
      <a href="DashboardServlet" class="btn-back">← Dashboard</a>
    </div>
  </header>

  <main>

    <div class="page-header">
      <h1>Transaction History</h1>
      <p>A complete record of all your incoming and outgoing transactions.</p>
    </div>

    <!-- Stats Cards -->
    <div class="stats-row">
      <div class="stat-card green">
        <div class="stat-label">Total Credits</div>
        <div class="stat-value">Rs. <%= String.format("%.2f", totalCredits) %></div>
      </div>
      <div class="stat-card red">
        <div class="stat-label">Total Debits</div>
        <div class="stat-value">Rs. <%= String.format("%.2f", totalDebits) %></div>
      </div>
      <div class="stat-card blue">
        <div class="stat-label">Transactions</div>
        <div class="stat-value"><%= txnCount %></div>
      </div>
      <div class="stat-card yellow">
        <div class="stat-label">Net Flow</div>
        <div class="stat-value" style="color:<%= netColor %>">
          <%= netSign %> Rs. <%= String.format("%.2f", Math.abs(netFlow)) %>
        </div>
      </div>
    </div>

    <!-- Filter Bar -->
    <div class="filter-bar">
      <div class="search-wrap">
        <span class="search-icon">⌕</span>
        <input class="filter-input" id="searchInput" type="text"
          placeholder="Search account, amount, type…" oninput="filterTable()"/>
      </div>
      <select class="filter-select" id="typeFilter" onchange="filterTable()">
        <option value="">All Types</option>
        <option value="TRANSFER">Transfer</option>
        <option value="DEPOSIT">Deposit</option>
        <option value="WITHDRAWAL">Withdrawal</option>
        <option value="PAYMENT">Payment</option>
      </select>
    </div>

    <!-- Table -->
    <div class="table-wrap">
      <div class="table-top">
        <span class="table-title">All Transactions</span>
        <span class="row-count" id="rowCount"><%= txnCount %> rows</span>
      </div>
      <table>
        <thead>
          <tr>
            <th>Sender</th>
            <th>Receiver</th>
            <th>Amount</th>
            <th>Type</th>
            <th class="hide-sm">Date &amp; Time</th>
          </tr>
        </thead>
        <tbody id="txnBody">
          <%= rows.toString() %>
        </tbody>
      </table>
    </div>

  </main>

  <script>
    function filterTable() {
      const q    = document.getElementById("searchInput").value.toLowerCase().trim();
      const type = document.getElementById("typeFilter").value.toUpperCase();
      let visible = 0;
      document.querySelectorAll("#txnBody tr").forEach(tr => {
        if (tr.classList.contains("empty-row")) return;
        const matchQ = !q    || (tr.dataset.search || "").includes(q);
        const matchT = !type || tr.dataset.type === type;
        tr.style.display = matchQ && matchT ? "" : "none";
        if (matchQ && matchT) visible++;
      });
      document.getElementById("rowCount").textContent = visible + " rows";
    }
  </script>

</body>
</html>