# 1. Chọn Base Image
FROM python:3.9-slim

# 2. Thiết lập thư mục làm việc
WORKDIR /app

# 3. Copy file requirements và cài đặt thư viện
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# 4. Copy toàn bộ mã nguồn vào container
COPY . .

# 5. Mở port
EXPOSE 5000

# 6. Lệnh chạy ứng dụng
CMD ["python", "app.py"]