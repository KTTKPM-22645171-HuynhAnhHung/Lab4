import os

# Đọc biến môi trường APP_ENV. Nếu không tồn tại, trả về giá trị 'Not Set'
app_env = os.getenv('APP_ENV', 'Not Set')

print("=========================================")
print(f"🚀 Ứng dụng đang chạy ở môi trường: {app_env}")
print("=========================================")