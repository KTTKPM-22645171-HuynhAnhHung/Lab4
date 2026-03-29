# Sử dụng Python bản slim cho nhẹ nhàng
FROM python:3.9-slim

# Thiết lập thư mục làm việc
WORKDIR /app

# Khai báo biến môi trường theo đúng yêu cầu của bài toán
ENV APP_ENV=development

# Copy file mã nguồn vào container
COPY app.py .

# Chạy script Python khi container khởi động
CMD ["python", "app.py"]