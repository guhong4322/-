# -*- coding: utf-8 -*-
"""campus_book 英文列名 -> 中文列名 统一映射（全局同名同义，保证每表内不冲突）"""
import re

# 表名 / 视图名 -> 中文（表名保持简洁；视图沿用 v_ 前缀）
TABLE_MAP = {
    "book": "图书", "college": "学院", "course": "课程", "credit_log": "信用流水",
    "favorite": "收藏", "listing": "挂单", "major": "专业", "message": "留言",
    "report": "举报", "review": "评价", "sale_order": "订单", "user": "用户",
    "want": "求购",
    "v_college_stats": "v_学院统计", "v_hot_books": "v_热门教材",
    "v_on_sale_books": "v_在售书架", "v_user_summary": "v_用户汇总",
}

COLUMN_MAP = {
    # book
    "book_id": "教材编号", "isbn": "ISBN书号", "title": "书名", "author": "作者",
    "publisher": "出版社", "edition": "版次", "price_new": "新书定价", "course_id": "课程编号",
    # college
    "college_id": "学院编号", "college_name": "学院名称",
    # course
    "course_name": "课程名称", "teacher": "授课教师",
    # major
    "major_id": "专业编号", "major_name": "专业名称",
    # user
    "user_id": "用户编号", "student_no": "学号", "username": "登录名",
    "password_hash": "密码摘要", "nickname": "昵称", "phone": "手机号",
    "role": "角色", "credit_score": "信用分", "reg_time": "注册时间", "status": "状态",
    # listing
    "listing_id": "挂单编号", "seller_id": "卖家编号", "book_cond": "成色",
    "price": "售价", "description": "商品描述", "audit_status": "审核状态", "pub_time": "发布时间",
    # sale_order
    "order_id": "订单编号", "buyer_id": "买家编号", "amount": "成交金额",
    "create_time": "创建时间", "complete_time": "完成时间",
    # review
    "review_id": "评价编号", "reviewer_id": "评价人编号", "reviewee_id": "被评价人编号",
    "rating": "评分", "content": "内容",
    # message
    "msg_id": "留言编号", "sender_id": "留言人编号", "offer_price": "议价出价",
    # want
    "want_id": "求购编号", "max_price": "心理最高价",
    # report
    "report_id": "举报编号", "reporter_id": "举报人编号", "reason": "原因",
    # favorite 无额外
    # credit_log 已改成中文，这里补反向用
}

# credit_log 已改的列名 -> 原英文（用于结果反向映射）
EXTRA_REVERSE = {
    "流水编号": "log_id", "用户编号": "user_id", "分值变动": "delta",
    "变动原因": "reason", "关联订单编号": "ref_order_id", "发生时间": "create_time",
}

REVERSE_MAP = {v: k for k, v in COLUMN_MAP.items()}
REVERSE_MAP.update(EXTRA_REVERSE)

# ENUM 状态值：英文 -> 中文（2026-12-08 全库中文化）
# 用于 SQL 字符串字面量翻译，让 app.py 无需逐处改状态值
STATUS_VALUE_MAP = {
    # 订单状态
    "pending_pay": "待付款", "paid": "已付款", "shipped": "已发货",
    "completed": "已完成", "cancelled": "已取消",
    # 挂单状态
    "on_sale": "在售", "locked": "已锁定", "sold": "已售出", "removed": "已下架",
    # 审核状态 / 举报状态（共用 pending）
    "pending": "待审核", "approved": "已通过", "rejected": "已驳回",
    "resolved": "已处理", "dismissed": "已驳回",
    # 求购状态
    "open": "求购中", "matched": "已匹配", "closed": "已关闭",
    # 用户角色 / 账号状态
    "student": "学生", "admin": "管理员", "active": "正常", "banned": "已封禁",
}
# 存储过程名：英文 -> 中文
PROC_MAP = {"sp_place_order": "事务下单", "sp_match_want": "求购匹配"}
# 触发器名（仅文档/提示用，SQL 不直接引用）
TRIGGER_MAP = {
    "trg_order_no_self": "禁自购", "trg_order_flow": "订单状态机校验",
    "trg_order_after": "订单完成联动", "trg_report_resolve": "举报处理联动",
}

# 合并列名 + 表名/视图名，用于 SQL 翻译（长名优先，避免 user_id 被 user 截断）
IDENT_MAP = dict(COLUMN_MAP)
IDENT_MAP.update(TABLE_MAP)

# 保护字符串字面量（单引号/双引号，含转义）
_STRING_RE = re.compile(r"'(?:[^'\\]|\\.)*'|\"(?:[^\"\\]|\\.)*\"")


def _replace_identifiers(seg):
    for en in sorted(IDENT_MAP, key=len, reverse=True):
        seg = re.sub(
            r"(?<![`\w])" + re.escape(en) + r"(?![\w])",
            "`" + IDENT_MAP[en] + "`",
            seg,
        )
    return seg


def _translate_string_literal(lit):
    """SQL 字符串字面量里的英文状态值 -> 中文（整体精确匹配，避免误伤普通文本）"""
    if len(lit) >= 2 and lit[0] == "'" and lit[-1] == "'":
        inner = lit[1:-1]
        if inner in STATUS_VALUE_MAP:
            return "'" + STATUS_VALUE_MAP[inner] + "'"
    return lit


def translate_sql(sql):
    """SQL 里的英文列名 -> 中文列名（带反引号）；字符串字面量里的状态值 -> 中文"""
    out, last = [], 0
    for m in _STRING_RE.finditer(sql):
        out.append(_replace_identifiers(sql[last:m.start()]))
        out.append(_translate_string_literal(m.group(0)))
        last = m.end()
    seg = _replace_identifiers(sql[last:])
    return "".join(out) + translate_backticked(seg)


def translate_backticked(sql):
    """翻译被反引号包裹的标识符 `old` -> `中文`（含列名和表名）"""
    pat = re.compile(r"`([^`]+)`")

    def repl(m):
        inner = m.group(1)
        return "`" + IDENT_MAP.get(inner, inner) + "`"

    return pat.sub(repl, sql)


def translate_result(row):
    """DictCursor 结果：中文键 -> 英文键（让上层模板/代码不用改）"""
    return {REVERSE_MAP.get(k, k): v for k, v in row.items()}


def translate_view_ddl(ddl):
    """视图 DDL：`别名`.`英文列` 的列引用 + AS 输出别名 都改中文（有映射的）"""
    pat = re.compile(r"(`[\w\u4e00-\u9fff（）()\-+]+`)\.(`[\w\u4e00-\u9fff（）()\-+]+`)")

    def repl(m):
        alias, col = m.group(1), m.group(2)
        inner = col[1:-1]
        if inner in COLUMN_MAP:
            return alias + ".`" + COLUMN_MAP[inner] + "`"
        return m.group(0)

    ddl = pat.sub(repl, ddl)

    # 表名/视图名（`book` -> `图书`），用 translate_backticked 处理裸反引号标识符
    ddl = translate_backticked(ddl)

    # AS `英文别名` -> AS `中文别名`（仅映射表内的）
    as_pat = re.compile(r"\bAS\s+(`[\w\u4e00-\u9fff（）()\-+]+`)")

    def repl_as(m):
        alias = m.group(1)
        inner = alias[1:-1]
        if inner in COLUMN_MAP:
            return "AS `" + COLUMN_MAP[inner] + "`"
        return m.group(0)

    return as_pat.sub(repl_as, ddl)
