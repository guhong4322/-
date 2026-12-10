# -*- coding: utf-8 -*-
"""数据库连接工具：基于 PyMySQL，提供查询/执行/事务封装

数据库列名已全部改为中文；本模块自动做双向翻译：
- 传入 SQL 里的英文列名 -> 中文列名（translate_sql）
- 返回的中文列名 dict -> 英文键（translate_result）
这样上层 app.py 和模板继续用英文编写，无需逐处修改。
"""
import pymysql
from pymysql.cursors import DictCursor
import config
from column_map import translate_sql, translate_result, PROC_MAP


def get_conn():
    """新建数据库连接（每次请求独占，用完关闭）"""
    return pymysql.connect(
        host=config.DB_HOST,
        port=config.DB_PORT,
        user=config.DB_USER,
        password=config.DB_PASSWORD,
        database=config.DB_NAME,
        charset=config.DB_CHARSET,
        cursorclass=DictCursor,
        autocommit=False,
    )


def _adapt(rows, one=False):
    """把结果的中文键翻回英文键"""
    if one:
        return translate_result(rows) if rows else rows
    return [translate_result(r) for r in rows]


def query(sql, args=None, one=False):
    """查询：返回 list[dict] 或单个 dict（自动翻译列名）"""
    sql = translate_sql(sql)
    conn = get_conn()
    try:
        with conn.cursor() as cur:
            cur.execute(sql, args or ())
            rows = cur.fetchone() if one else cur.fetchall()
            return _adapt(rows, one)
    finally:
        conn.close()


def execute(sql, args=None):
    """执行单条写操作，返回 lastrowid（自动翻译列名）"""
    sql = translate_sql(sql)
    conn = get_conn()
    try:
        with conn.cursor() as cur:
            cur.execute(sql, args or ())
            conn.commit()
            return cur.lastrowid
    except Exception:
        conn.rollback()
        raise
    finally:
        conn.close()


def call_proc(proc_name, args=()):
    """调用存储过程（如 sp_place_order），返回 (结果集, out参数)；过程名自动映射为中文"""
    proc_name = PROC_MAP.get(proc_name, proc_name)
    conn = get_conn()
    try:
        with conn.cursor() as cur:
            cur.callproc(proc_name, args)
            result = cur.fetchall()
            conn.commit()
            # OUT 参数以 @_procname_0 形式返回
            out_vals = []
            for i in range(len(args)):
                cur.execute(f"SELECT @_{proc_name}_{i}")
                row = cur.fetchone()
                out_vals.append(list(row.values())[0] if row else None)
            return result, out_vals
    except Exception:
        conn.rollback()
        raise
    finally:
        conn.close()
