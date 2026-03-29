# Sử dụng python:3.9 làm base image
FROM python:3.9

# Thiết lập thư mục làm việc bên trong container
WORKDIR /app

# Copy file requirements.txt vào thư mục làm việc
COPY requirements.txt .

# Cài đặt các thư viện cần thiết (ở đây là Flask)
RUN pip install --no-cache-dir -r requirements.txt

# Copy toàn bộ mã nguồn ứng dụng vào container
COPY . .

# Mở cổng 5000 để container có thể giao tiếp với bên ngoài
EXPOSE 5000

# Lệnh khởi chạy ứng dụng Flask
CMD ["python", "app.py"]