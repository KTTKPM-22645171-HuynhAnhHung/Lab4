# Sử dụng node:18 làm base image theo yêu cầu
FROM node:18

# Thiết lập thư mục làm việc bên trong container
WORKDIR /usr/src/app

# Copy package.json và package-lock.json (nếu có) vào container
COPY package*.json ./

# Cài đặt các thư viện (nếu ứng dụng của bạn cần)
RUN npm install

# Copy toàn bộ mã nguồn của ứng dụng vào container
COPY . .

# Mở cổng 3000 để container có thể giao tiếp với bên ngoài
EXPOSE 3000

# Lệnh khởi chạy ứng dụng khi container bắt đầu
CMD ["node", "app.js"]