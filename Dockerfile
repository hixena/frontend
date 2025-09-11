# 使用官方 Node.js 镜像（版本需匹配项目）
FROM node:18-alpine AS builder

# 设置工作目录
WORKDIR /app

# 复制依赖清单
COPY package*.json ./

# 安装所有依赖（包括 devDependencies，因 react-scripts 需要）
RUN npm install

# 复制源码
COPY . .

# 构建生产包
RUN npm run build

# ========== 运行阶段 ==========
FROM nginx:alpine

# 从构建阶段复制构建产物
COPY --from=builder /app/build /usr/share/nginx/html

# 复制自定义 Nginx 配置（解决前端路由问题）
COPY nginx.conf /etc/nginx/conf.d/default.conf

# 暴露端口
EXPOSE 80

# Nginx 会自动启动，无需 CMD