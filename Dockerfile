# 使用Golang的基础镜像
FROM golang:latest

# 设置工作目录
WORKDIR /app

# 将本地的代码复制到容器中
COPY . .

# 构建应用程序
RUN go build -o main .

# 暴露容器的端口
EXPOSE 7080

# 运行应用程序
CMD ["./main"]