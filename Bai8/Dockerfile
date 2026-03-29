# Sử dụng base image postgres:15 theo yêu cầu
FROM postgres:15

# Thiết lập các biến môi trường cơ bản để khởi tạo database
# (Trong thực tế, password thường được truyền qua lệnh run thay vì ghi cứng ở đây)
ENV POSTGRES_USER=admin
ENV POSTGRES_PASSWORD=secretpassword
ENV POSTGRES_DB=congty_db

# Copy file init.sql từ máy tính vào thư mục khởi tạo đặc biệt của PostgreSQL
COPY init.sql /docker-entrypoint-initdb.d/

# Mở cổng mặc định của PostgreSQL
EXPOSE 5432