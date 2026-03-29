# ==========================================
# STAGE 1: BUILD (Sử dụng node:18 theo yêu cầu)
# ==========================================
FROM node:18 AS builder

# Thiết lập thư mục làm việc trong Stage 1
WORKDIR /app

# Copy package.json và cài đặt TẤT CẢ thư viện (bao gồm cả devDependencies để phục vụ việc build)
COPY package*.json ./
RUN npm install

# Copy toàn bộ mã nguồn vào
COPY . .

# Chạy lệnh build (ví dụ: biên dịch TypeScript ra JavaScript, kết quả xuất ra thư mục 'dist')
RUN npm run build


# ==========================================
# STAGE 2: RUN (Sử dụng node:18-alpine theo yêu cầu)
# ==========================================
FROM node:18-alpine

# Thiết lập thư mục làm việc trong Stage 2
WORKDIR /app

# Copy package.json sang Stage 2
COPY package*.json ./

# Ở môi trường chạy thực tế, chúng ta CHỈ cài đặt các thư viện cần thiết (bỏ qua devDependencies)
RUN npm install --only=production

# BƯỚC QUAN TRỌNG NHẤT: Chỉ copy thư mục 'dist' (chứa code đã build) từ Stage 1 (builder) sang Stage 2
COPY --from=builder /app/dist ./dist

# Mở cổng 3000
EXPOSE 3000

# Khởi chạy ứng dụng từ file đã build
CMD ["node", "dist/app.js"]