# Sử dụng base image redis bản mới nhất theo yêu cầu
FROM redis:latest

# Tạo một thư mục chứa cấu hình bên trong container (tùy chọn nhưng nên làm cho gọn gàng)
WORKDIR /usr/local/etc/redis

# Copy file cấu hình từ máy tính vào trong container
COPY redis.conf .

# Mở cổng mặc định của Redis
EXPOSE 6379

# Ghi đè lệnh khởi chạy mặc định để Redis sử dụng file cấu hình tùy chỉnh vừa copy
CMD ["redis-server", "/usr/local/etc/redis/redis.conf"]