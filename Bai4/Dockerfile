# Sử dụng image Nginx bản mới nhất theo yêu cầu
FROM nginx:latest

# Copy file index.html từ máy tính vào thư mục mặc định của Nginx trong container
COPY index.html /usr/share/nginx/html/index.html

# Mở cổng 80 (cổng mặc định của HTTP server)
EXPOSE 80

# (Không cần lệnh CMD vì base image nginx đã có sẵn lệnh khởi chạy server tự động)