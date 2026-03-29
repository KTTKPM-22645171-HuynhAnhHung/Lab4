# ==========================================
# GIAI ĐOẠN 1: BUILD (Biên dịch mã nguồn)
# ==========================================
# Sử dụng image golang chính thức để làm môi trường build
FROM golang:1.22-alpine AS builder

# Đặt thư mục làm việc
WORKDIR /app

# Copy file cấu hình module và tải dependencies (nếu có)
COPY go.mod ./
# RUN go mod download (bỏ qua vì app này quá đơn giản, không dùng thư viện ngoài)

# Copy mã nguồn vào container
COPY *.go ./

# Biên dịch ứng dụng thành một file chạy duy nhất có tên là 'server'
# CGO_ENABLED=0 giúp tạo ra file chạy độc lập, không phụ thuộc thư viện C của hệ thống
RUN CGO_ENABLED=0 GOOS=linux go build -o /server

# ==========================================
# GIAI ĐOẠN 2: RUN (Chạy ứng dụng)
# ==========================================
# Sử dụng alpine (Linux siêu nhẹ, chỉ ~5MB) làm môi trường chạy
FROM alpine:latest

WORKDIR /root/

# Chỉ copy đúng file 'server' đã được build từ Giai đoạn 1 sang Giai đoạn 2
COPY --from=builder /server .

# Mở cổng 8080
EXPOSE 8080

# Chạy file thực thi
CMD ["./server"]