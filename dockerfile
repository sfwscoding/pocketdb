# ใช้ Alpine Linux เป็น Base Image เพื่อให้มีขนาดเล็ก
FROM alpine:latest

# ตั้งค่าเวอร์ชันของ PocketBase ที่ต้องการ
ARG PB_VERSION="0.33.0"

# ติดตั้งเครื่องมือที่จำเป็น (wget, unzip) และดาวน์โหลด PocketBase
RUN apk add --no-cache wget unzip && \
    wget -q "https://github.com/pocketbase/pocketbase/releases/download/v${PB_VERSION}/pocketbase_${PB_VERSION}_linux_amd64.zip" -O pb.zip && \
    unzip -q pb.zip -d /pb && \
    rm pb.zip && \
    apk del wget unzip

# เปิด Port ที่ PocketBase จะทำงาน
EXPOSE 8080

# ตั้งค่า Command เริ่มต้น
# --dir="/data/pb_data" คือการบอกให้ PocketBase เก็บข้อมูลไว้ที่ Path นี้ (ซึ่งเราจะ Mount Disk มาที่นี่)
# --http="0.0.0.0:8080" คือการบอกให้ PocketBase รันบน Port 8080 ภายใน Container
CMD ["/pb/pocketbase", "serve", "--dir=/data/pb_data", "--http=0.0.0.0:8080"]