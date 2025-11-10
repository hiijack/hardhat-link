# 使用 Node 作为基础镜像
FROM node:24-alpine

# 设置工作目录
WORKDIR /app

# 复制项目文件
COPY package*.json ./
RUN npm install

COPY . .

# 默认运行 Hardhat 节点
CMD ["npx", "hardhat", "node", "--hostname", "0.0.0.0"]
