"""
Student Name : Ndayisenga Kevin
Student ID   : 29397
Group        : C
Project      : RentGuard Rwanda
Phase        : VII - Innovation (web app + Smart Automation monitor)

A small Flask app connected to the real Oracle PDB C_29397_KEVIN_RENTGUARD_DB.
- It READS data through views/tables.
- It WRITES only by calling PL/SQL procedures (PR_RECORD_PAYMENT,
  PR_NIGHTLY_ARREARS_CHECK). The app account has no INSERT/UPDATE/DELETE
  privilege, so the Phase VI weekday/holiday triggers cannot be bypassed.
- Every SQL statement uses bind variables (no string concatenation).
Credentials come from environment variables, never from the source code.
"""
import os
import oracledb
from flask import Flask, request, redirect, url_for, render_template_string, flash

app = Flask(__name__)
app.secret_key = os.environ.get("RG_SECRET_KEY", "change-me-locally")


def get_conn():
    return oracledb.connect(
        user=os.environ["RG_DB_USER"],          # e.g. RENTGUARD_APP
        password=os.environ["RG_DB_PASSWORD"],  # <your_password>, set in your shell
        dsn=os.environ["RG_DB_DSN"],            # e.g. localhost:1521/c_29397_kevin_rentguard_db
    )


def query(sql, binds=None):
    with get_conn() as conn:
        cur = conn.cursor()
        cur.execute(sql, binds or {})
        cols = [c[0] for c in cur.description]
        return cols, cur.fetchall()


PAGE = """
<!doctype html><title>RentGuard Rwanda</title>
<style>
 body{font-family:Arial,sans-serif;margin:24px;background:#f4f6f5;color:#1d2b27}
 h1{margin:0 0 4px} .sub{color:#53635e;margin-bottom:18px}
 .kpis{display:flex;gap:14px;margin-bottom:18px}
 .kpi{background:#fff;border-radius:8px;padding:14px 18px;min-width:170px;box-shadow:0 1px 3px #0002}
 .kpi b{display:block;font-size:26px} table{border-collapse:collapse;background:#fff;width:100%;margin-bottom:22px}
 th,td{border-bottom:1px solid #e2e8e5;padding:6px 10px;text-align:left;font-size:14px}
 th{background:#1f5c4a;color:#fff} .DENIED{color:#b00020;font-weight:bold}
 .msg{padding:10px;border-radius:6px;margin-bottom:12px;background:#fff3cd}
 .err{background:#f8d7da} .ok{background:#d4edda} form{display:inline}
 input,select,button{padding:6px;margin-right:6px} .box{background:#fff;padding:14px;border-radius:8px;margin-bottom:18px}
</style>
<h1>RentGuard Rwanda</h1>
<div class="sub">Connected PDB: <b>{{ pdb }}</b> &middot; DB user: <b>{{ dbuser }}</b> &middot; Ndayisenga Kevin, 29397, Group C</div>
{% for cat, m in messages %}<div class="msg {{cat}}">{{ m }}</div>{% endfor %}
<div class="kpis">
 <div class="kpi"><b>{{ k.n }}</b>overdue invoices</div>
 <div class="kpi"><b>{{ '{:,.0f}'.format(k.bal) }} RWF</b>outstanding balance</div>
 <div class="kpi"><b>{{ k.alerts }}</b>unread arrears alerts</div>
</div>
<div class="box"><h3>Record a payment (calls PR_RECORD_PAYMENT)</h3>
 <form method="post" action="/pay">
  Invoice ID <input name="invoice_id" size="8" required>
  Amount (RWF) <input name="amount" size="10" required>
  Method <select name="method"><option>CASH</option><option>MOBILE_MONEY</option><option>BANK</option></select>
  <button>Record payment</button></form>
 &nbsp; <form method="post" action="/run-check"><button>Run nightly arrears check now</button></form>
 &nbsp; <form method="get" action="/">Search tenant <input name="q" value="{{ q }}"><button>Search</button></form>
</div>
<h3>Overdue invoices{% if q %} &mdash; tenant like "{{ q }}"{% endif %}</h3>
{{ t_overdue|safe }}
<h3>Arrears alerts (created by the scheduled job)</h3>{{ t_alerts|safe }}
<h3>Automation job runs</h3>{{ t_jobs|safe }}
<h3>Audit log (allowed and denied attempts)</h3>{{ t_audit|safe }}
"""


def html_table(cols, rows):
    from markupsafe import escape
    out = "<table><tr>" + "".join(f"<th>{escape(c)}</th>" for c in cols) + "</tr>"
    for r in rows:
        out += "<tr>" + "".join(
            f'<td class="{escape(v)}">{escape(v)}</td>' if v == "DENIED" else f"<td>{escape('' if v is None else v)}</td>"
            for v in r) + "</tr>"
    return out + "</table>"


@app.route("/")
def dashboard():
    q = request.args.get("q", "").strip()
    try:
        _, pdbrow = query("SELECT SYS_CONTEXT('USERENV','CON_NAME'), USER FROM DUAL")
        # bind variable :q -> an injection attempt is treated as plain text
        oc, orows = query(
            "SELECT INVOICE_ID, TENANT_NAME, DUE_DATE, DAYS_OVERDUE, AMOUNT_DUE, LATE_FEE, BALANCE "
            "FROM KEVIN_ADMIN.VW_OVERDUE_INVOICES WHERE UPPER(TENANT_NAME) LIKE UPPER(:q) "
            "ORDER BY DAYS_OVERDUE DESC FETCH FIRST 25 ROWS ONLY", {"q": f"%{q}%"})
        _, kr = query("SELECT COUNT(*), NVL(SUM(BALANCE),0) FROM KEVIN_ADMIN.VW_OVERDUE_INVOICES")
        _, ar = query("SELECT COUNT(*) FROM KEVIN_ADMIN.ARREARS_ALERT WHERE IS_READ = :n", {"n": "N"})
        ac, arows = query("SELECT ALERT_ID, INVOICE_ID, CREATED_AT, MESSAGE FROM KEVIN_ADMIN.ARREARS_ALERT "
                          "ORDER BY ALERT_ID DESC FETCH FIRST 10 ROWS ONLY")
        jc, jrows = query("SELECT RUN_ID, JOB_NAME, RUN_AT, STATUS, FEES_UPDATED, ALERTS_CREATED, MESSAGE "
                          "FROM KEVIN_ADMIN.JOB_RUN_LOG ORDER BY RUN_ID DESC FETCH FIRST 8 ROWS ONLY")
        uc, urows = query("SELECT LOG_ID, TABLE_NAME, ACTION, CHANGED_BY, CHANGED_AT, OPERATION_RESULT, ERROR_MESSAGE "
                          "FROM KEVIN_ADMIN.AUDIT_LOG ORDER BY LOG_ID DESC FETCH FIRST 10 ROWS ONLY")
    except oracledb.Error as e:
        return f"<h2>Database connection problem</h2><pre>{e}</pre>", 500
    msgs = [(c, m) for c, m in [(cat, msg) for cat, msg in _flashed()]]
    return render_template_string(
        PAGE, pdb=pdbrow[0][0], dbuser=pdbrow[0][1], q=q, messages=msgs,
        k=type("K", (), {"n": kr[0][0], "bal": kr[0][1], "alerts": ar[0][0]}),
        t_overdue=html_table(oc, orows), t_alerts=html_table(ac, arows),
        t_jobs=html_table(jc, jrows), t_audit=html_table(uc, urows))


def _flashed():
    from flask import get_flashed_messages
    return get_flashed_messages(with_categories=True)


@app.route("/pay", methods=["POST"])
def pay():
    try:
        invoice_id = int(request.form["invoice_id"])
        amount = float(request.form["amount"])
    except ValueError:
        flash("Invoice ID and amount must be numbers.", "err")
        return redirect(url_for("dashboard"))
    try:
        with get_conn() as conn:
            conn.cursor().callproc("KEVIN_ADMIN.PR_RECORD_PAYMENT", [invoice_id, amount, request.form["method"]])
            conn.commit()
        flash(f"Payment of {amount:,.0f} RWF recorded for invoice {invoice_id}.", "ok")
    except oracledb.Error as e:
        # Business rules live in PL/SQL: e.g. ORA-20061 on weekdays/holidays is shown as-is.
        flash(f"Database rule: {str(e).splitlines()[0]}", "err")
    return redirect(url_for("dashboard"))


@app.route("/run-check", methods=["POST"])
def run_check():
    try:
        with get_conn() as conn:
            conn.cursor().callproc("KEVIN_ADMIN.PR_NIGHTLY_ARREARS_CHECK")
        flash("Arrears check executed. See the job-run table below.", "ok")
    except oracledb.Error as e:
        flash(f"Database error: {str(e).splitlines()[0]}", "err")
    return redirect(url_for("dashboard"))


if __name__ == "__main__":
    app.run(host="127.0.0.1", port=5000, debug=False)
