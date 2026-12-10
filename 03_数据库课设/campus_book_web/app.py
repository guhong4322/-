# -*- coding: utf-8 -*-
"""
campus_book 校园二手书交易平台 · Web 系统
课程设计交付版 —— Flask + MySQL
业务规则复用数据库层的视图 / 触发器 / 存储过程
"""
import hashlib
import re
from datetime import datetime
from flask import (
    Flask, render_template, request, redirect, url_for,
    session, jsonify, flash, g
)
import requests
import db
import config

app = Flask(__name__)
app.secret_key = config.SECRET_KEY


# ---------------- 全局模板变量 ----------------
@app.context_processor
def inject_user():
    return dict(current_user=session.get("user"), now=datetime.now())


def login_required(fn):
    """登录校验装饰器（页面用）"""
    from functools import wraps
    @wraps(fn)
    def wrapper(*args, **kwargs):
        if not session.get("user"):
            flash("请先登录")
            return redirect(url_for("login"))
        return fn(*args, **kwargs)
    return wrapper


def sha256(pwd):
    return hashlib.sha256(pwd.encode("utf-8")).hexdigest()


# ==================== 页面路由 ====================

@app.route("/")
def index():
    """首页：在售书架（直接读视图 v_在售书架）"""
    kw = request.args.get("kw", "").strip()
    # 在视图基础上补出 book_id，供详情页链接使用
    base = """SELECT v.*, b.book_id FROM v_on_sale_books v
              JOIN book b ON v.isbn = b.isbn"""
    if kw:
        books = db.query(
            base + """ WHERE v.title LIKE %s OR v.author LIKE %s OR v.isbn LIKE %s
                       ORDER BY v.listing_id DESC""",
            (f"%{kw}%", f"%{kw}%", f"%{kw}%")
        )
    else:
        books = db.query(base + " ORDER BY v.listing_id DESC")
    return render_template("index.html", books=books, kw=kw)


@app.route("/login", methods=["GET", "POST"])
def login():
    if request.method == "POST":
        username = request.form.get("username", "").strip()
        pwd = request.form.get("password", "")
        user = db.query(
            "SELECT * FROM user WHERE username=%s AND password_hash=%s",
            (username, sha256(pwd)), one=True
        )
        if user:
            session["user"] = dict(user)
            flash(f"欢迎回来，{user['nickname']}")
            return redirect(url_for("index"))
        flash("用户名或密码错误")
    return render_template("login.html", mode="login")


@app.route("/register", methods=["GET", "POST"])
def register():
    if request.method == "POST":
        student_no = request.form.get("student_no", "").strip()
        username = request.form.get("username", "").strip()
        nickname = request.form.get("nickname", "").strip()
        pwd = request.form.get("password", "")
        phone = request.form.get("phone", "").strip() or None
        major_id = request.form.get("major_id") or None
        # 检查重名
        if db.query("SELECT 1 FROM user WHERE username=%s", (username,), one=True):
            flash("用户名已存在")
        elif db.query("SELECT 1 FROM user WHERE student_no=%s", (student_no,), one=True):
            flash("该学号已注册")
        else:
            db.execute(
                """INSERT INTO user (student_no, username, password_hash, nickname, phone, major_id)
                   VALUES (%s,%s,%s,%s,%s,%s)""",
                (student_no, username, sha256(pwd), nickname, phone, major_id)
            )
            flash("注册成功，请登录")
            return redirect(url_for("login"))
    majors = db.query("SELECT * FROM major ORDER BY major_id")
    return render_template("login.html", mode="register", majors=majors)


@app.route("/logout")
def logout():
    session.clear()
    flash("已退出登录")
    return redirect(url_for("index"))


@app.route("/book/<int:book_id>")
def book_detail(book_id):
    """教材详情：该书全部在售挂单"""
    book = db.query("SELECT * FROM book WHERE book_id=%s", (book_id,), one=True)
    listings = db.query(
        """SELECT l.*, u.nickname AS seller, u.credit_score
           FROM listing l JOIN user u ON l.seller_id=u.user_id
           WHERE l.book_id=%s AND l.status='on_sale' AND l.audit_status='approved'
           ORDER BY l.price""",
        (book_id,)
    )
    return render_template("book.html", book=book, listings=listings)


@app.route("/listing/new", methods=["GET", "POST"])
@login_required
def new_listing():
    """发布挂单"""
    if request.method == "POST":
        book_id = request.form.get("book_id")
        book_cond = request.form.get("book_cond", "九成新")
        price = request.form.get("price")
        description = request.form.get("description", "").strip()
        try:
            db.execute(
                """INSERT INTO listing (seller_id, book_id, book_cond, price, description, status, audit_status)
                   VALUES (%s,%s,%s,%s,%s,'on_sale','pending')""",
                (session["user"]["user_id"], book_id, book_cond, price, description)
            )
            flash("挂单已提交，待管理员审核（审核状态=待审核）")
            return redirect(url_for("my_listings"))
        except Exception as e:
            flash(f"发布失败：{e}")
    books = db.query("SELECT book_id,title,isbn,price_new FROM book ORDER BY title")
    return render_template("new_listing.html", books=books)


@app.route("/my")
@login_required
def my_center():
    """个人中心：读视图 v_user_summary + 收藏 + 求购"""
    uid = session["user"]["user_id"]
    summary = db.query("SELECT * FROM v_user_summary WHERE user_id=%s", (uid,), one=True)
    orders = db.query(
        """SELECT o.*, l.book_id, b.title, u.nickname AS seller
           FROM sale_order o JOIN listing l ON o.listing_id=l.listing_id
           JOIN book b ON l.book_id=b.book_id JOIN user u ON l.seller_id=u.user_id
           WHERE o.buyer_id=%s ORDER BY o.create_time DESC""", (uid,)
    )
    my_listings = db.query(
        """SELECT l.*, b.title FROM listing l JOIN book b ON l.book_id=b.book_id
           WHERE l.seller_id=%s ORDER BY l.pub_time DESC""", (uid,)
    )
    favorites = db.query(
        """SELECT f.*, l.price, b.title FROM favorite f
           JOIN listing l ON f.listing_id=l.listing_id JOIN book b ON l.book_id=b.book_id
           WHERE f.user_id=%s""", (uid,)
    )
    wants = db.query("SELECT w.*, b.title FROM want w JOIN book b ON w.book_id=b.book_id WHERE w.buyer_id=%s", (uid,))
    return render_template("my.html", summary=summary, orders=orders,
                           my_listings=my_listings, favorites=favorites, wants=wants)


@app.route("/my/listings")
@login_required
def my_listings():
    uid = session["user"]["user_id"]
    items = db.query(
        """SELECT l.*, b.title FROM listing l JOIN book b ON l.book_id=b.book_id
           WHERE l.seller_id=%s ORDER BY l.pub_time DESC""", (uid,)
    )
    return render_template("my_listings.html", items=items)


@app.route("/order/<int:order_id>")
@login_required
def order_detail(order_id):
    order = db.query(
        """SELECT o.*, b.title, b.isbn, u.nickname AS seller, u.user_id AS seller_id,
                  s.nickname AS buyer
           FROM sale_order o JOIN listing l ON o.listing_id=l.listing_id
           JOIN book b ON l.book_id=b.book_id
           JOIN user u ON l.seller_id=u.user_id
           JOIN user s ON o.buyer_id=s.user_id
           WHERE o.order_id=%s""", (order_id,), one=True
    )
    review = db.query("SELECT * FROM review WHERE order_id=%s", (order_id,), one=True)
    return render_template("order.html", order=order, review=review)


@app.route("/admin")
@login_required
def admin():
    """管理端：待审核挂单 + 统计视图"""
    if session["user"].get("role") != "admin":
        flash("需要管理员权限")
        return redirect(url_for("index"))
    pending = db.query(
        """SELECT l.*, b.title, u.nickname AS seller FROM listing l
           JOIN book b ON l.book_id=b.book_id JOIN user u ON l.seller_id=u.user_id
           WHERE l.audit_status='pending' ORDER BY l.pub_time"""
    )
    stats = db.query("SELECT * FROM v_college_stats")
    hot = db.query("SELECT * FROM v_hot_books LIMIT 10")
    return render_template("admin.html", pending=pending, stats=stats, hot=hot)


# ==================== 智能问答（Dify Text2SQL 工作流） ====================

@app.route("/ask")
def ask():
    """智能问答页：中文提问 → Dify 生成 SQL → 查询 campus_book → 返回结果"""
    examples = [
        "一共有多少本图书？",
        "在售挂单一共有多少个？",
        "每个学院的在售书数量分别是多少？",
        "信用分最高的 5 位用户是谁？",
        "价格最高的 10 本在售教材是哪些？",
    ]
    return render_template("ask.html", examples=examples)


def _markdown_table_to_html(text):
    """把 Dify 返回的 markdown 表格转成 HTML 表格；非表格原样返回。"""
    lines = [ln.strip() for ln in (text or "").splitlines() if ln.strip()]
    if len(lines) < 2 or not all(ln.startswith("|") for ln in lines):
        return None
    cells = [[c.strip() for c in ln.strip("|").split("|")] for ln in lines]
    if len(cells) < 2 or not all(set(c) <= set("-: ") for c in cells[1]):
        return None
    header = cells[0]
    rows = cells[2:]
    head_html = "".join(f"<th>{c}</th>" for c in header)
    body_html = "".join(
        "<tr>" + "".join(f"<td>{c}</td>" for c in row) + "</tr>" for row in rows
    )
    return f'<table class="table result-table"><thead><tr>{head_html}</tr></thead><tbody>{body_html}</tbody></table>'


@app.route("/api/ask", methods=["POST"])
def api_ask():
    """后端代理调 Dify Service API：密钥不出服务端，前端只拿到结果。"""
    question = request.form.get("question", "").strip()
    if not question:
        return jsonify(ok=False, msg="请输入问题")
    if len(question) > 500:
        return jsonify(ok=False, msg="问题太长了，请控制在 500 字以内")
    try:
        resp = requests.post(
            config.DIFY_API_BASE.rstrip("/") + "/workflows/run",
            headers={"Authorization": "Bearer " + config.DIFY_API_KEY},
            json={
                "inputs": {"query": question},
                "response_mode": "blocking",
                "user": config.DIFY_USER,
            },
            timeout=config.DIFY_TIMEOUT,
        )
        payload = resp.json()
    except requests.exceptions.Timeout:
        return jsonify(ok=False, msg="查询超时，请稍后重试")
    except Exception as e:
        return jsonify(ok=False, msg=f"连接 Dify 失败：{e}")

    run = payload.get("data") or {}
    status = run.get("status")
    if resp.status_code != 200 or status != "succeeded":
        err = run.get("error") or payload.get("message") or "未知错误"
        return jsonify(ok=False, msg=f"工作流执行失败：{err}")

    raw = (run.get("outputs") or {}).get("result", "")
    table_html = _markdown_table_to_html(raw)
    return jsonify(
        ok=True,
        answer=raw,
        html=table_html,
        elapsed=run.get("elapsed_time"),
    )


# ==================== API 路由（供前端 AJAX / 未来 Agent 调用） ====================

@app.route("/api/books")
def api_books():
    kw = request.args.get("kw", "")
    rows = db.query(
        "SELECT * FROM book WHERE title LIKE %s OR isbn LIKE %s ORDER BY book_id",
        (f"%{kw}%", f"%{kw}%")
    )
    return jsonify(rows)


@app.route("/api/order", methods=["POST"])
@login_required
def api_place_order():
    """下单：直接调用数据库存储过程「事务下单」（事务在过程内）"""
    data = request.get_json(silent=True) or request.form
    listing_id = data.get("listing_id")
    try:
        db.call_proc("sp_place_order", (int(listing_id), session["user"]["user_id"]))
        return jsonify(ok=True, msg="下单成功，挂单已锁定")
    except Exception as e:
        return jsonify(ok=False, msg=str(e)), 400


@app.route("/api/order/<int:order_id>/status", methods=["POST"])
@login_required
def api_order_status(order_id):
    """更新订单状态：由触发器「订单状态机校验」校验合法流转 +「订单完成联动」联动"""
    status = request.form.get("status")
    try:
        db.execute("UPDATE sale_order SET status=%s, complete_time=NOW() WHERE order_id=%s",
                   (status, order_id))
        return jsonify(ok=True, msg="状态已更新（已触发数据库联动）")
    except Exception as e:
        return jsonify(ok=False, msg=str(e)), 400


@app.route("/api/review", methods=["POST"])
@login_required
def api_review():
    data = request.form
    try:
        db.execute(
            """INSERT INTO review (order_id, reviewer_id, reviewee_id, rating, content)
               VALUES (%s,%s,%s,%s,%s)""",
            (data.get("order_id"), session["user"]["user_id"], data.get("reviewee_id"),
             data.get("rating"), data.get("content", ""))
        )
        return jsonify(ok=True, msg="评价成功")
    except Exception as e:
        return jsonify(ok=False, msg=str(e)), 400


@app.route("/api/want", methods=["POST"])
@login_required
def api_want():
    data = request.form
    try:
        db.execute(
            "INSERT INTO want (buyer_id, book_id, max_price) VALUES (%s,%s,%s)",
            (session["user"]["user_id"], data.get("book_id"), data.get("max_price"))
        )
        return jsonify(ok=True, msg="求购已发布")
    except Exception as e:
        return jsonify(ok=False, msg=str(e)), 400


@app.route("/api/favorite", methods=["POST"])
@login_required
def api_favorite():
    data = request.form
    uid = session["user"]["user_id"]
    lid = data.get("listing_id")
    if data.get("action") == "cancel":
        db.execute("DELETE FROM favorite WHERE user_id=%s AND listing_id=%s", (uid, lid))
        return jsonify(ok=True, msg="已取消收藏")
    try:
        db.execute("INSERT INTO favorite (user_id, listing_id) VALUES (%s,%s)", (uid, lid))
        return jsonify(ok=True, msg="收藏成功")
    except Exception as e:
        return jsonify(ok=False, msg=str(e)), 400


@app.route("/api/audit/<int:listing_id>", methods=["POST"])
@login_required
def api_audit(listing_id):
    if session["user"].get("role") != "admin":
        return jsonify(ok=False, msg="无权限"), 403
    result = request.form.get("result")  # approved / rejected
    db.execute("UPDATE listing SET audit_status=%s WHERE listing_id=%s", (result, listing_id))
    return jsonify(ok=True, msg="审核完成")


@app.route("/api/credit_log")
@login_required
def api_credit_log():
    # credit_log 的 create_time 列已改名为「发生时间」（与其他表不同），直接写死中文列名
    rows = db.query(
        "SELECT * FROM credit_log WHERE `用户编号`=%s ORDER BY `发生时间` DESC",
        (session["user"]["user_id"],)
    )
    return jsonify(rows)


# ==================== 启动 ====================
if __name__ == "__main__":
    app.run(host="127.0.0.1", port=5000, debug=True)
