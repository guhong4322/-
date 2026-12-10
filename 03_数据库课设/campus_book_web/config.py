# -*- coding: utf-8 -*-
"""campus_book Web 系统配置"""
import os

# 数据库配置（可用环境变量覆盖）
DB_HOST = os.getenv("CB_DB_HOST", "127.0.0.1")
DB_PORT = int(os.getenv("CB_DB_PORT", "3306"))
DB_USER = os.getenv("CB_DB_USER", "root")
DB_PASSWORD = os.getenv("CB_DB_PASSWORD", "123456")
DB_NAME = os.getenv("CB_DB_NAME", "campus_book")
DB_CHARSET = "utf8mb4"

SECRET_KEY = os.getenv("CB_SECRET_KEY", "campus_book_course_design_2026")

# 每页显示条数
PER_PAGE = 12

# Dify 数据库问答工作流（智能问答页用）
# 密钥只留在服务端，前端不会拿到；可用环境变量覆盖
DIFY_API_BASE = os.getenv("CB_DIFY_API_BASE", "http://localhost/v1")
DIFY_API_KEY = os.getenv("CB_DIFY_API_KEY", "appcZaeryUgMSAfszgUvM77Fxvh")
DIFY_USER = os.getenv("CB_DIFY_USER", "campus_book_web")
DIFY_TIMEOUT = int(os.getenv("CB_DIFY_TIMEOUT", "120"))
