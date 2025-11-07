# 使用官方 Python 基础镜像
FROM python:3.7-slim

# 设置工作目录
WORKDIR /app

# 将项目文件复制进容器
COPY . /app

# 安装系统依赖（geatpy、numpy、sklearn 需要 C 编译环境）
RUN apt-get update && apt-get install -y gcc g++ && \
    pip install --upgrade pip && \
    pip install Django==2.1.8 geatpy==2.2.3 requests==2.14.2 numpy==1.16.4 scikit_learn==0.22 django-cors-headers==3.1.1 && \
    apt-get clean && rm -rf /var/lib/apt/lists/*

# 暴露 Django 端口
EXPOSE 8000

# 启动命令
CMD ["python", "manage.py", "runserver", "0.0.0.0:8000"]