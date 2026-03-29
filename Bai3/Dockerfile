# Đổi từ node:18-alpine sang node:22-alpine để tương thích với Vite
FROM node:22-alpine

# Thiết lập thư mục làm việc bên trong container
WORKDIR /app

# Copy package.json và package-lock.json vào container
COPY package*.json ./

# Cài đặt các dependencies
RUN npm install

# Copy toàn bộ mã nguồn của ứng dụng vào container
COPY . .

# Build ứng dụng React (Vite sẽ xuất kết quả ra thư mục 'dist')
RUN npm run build

# Cài đặt thư viện 'serve' global để phục vụ các file tĩnh sau khi build
RUN npm install -g serve

# Mở cổng 3000 để container giao tiếp với bên ngoài
EXPOSE 3000

# Chạy ứng dụng bằng cách trỏ tới thư mục 'dist' của Vite
CMD ["serve", "-s", "dist", "-l", "3000"]