# 🔗 n8n

Nền tảng tự động hoá workflow (no-code/low-code), nối API và dịch vụ với nhau.

- **Ảnh:** `n8nio/n8n:latest`
- **Cổng nội bộ:** 5678
- **dbNeed:** sqlite-embed

> ⚠ **Lưu ý dữ liệu:** app dùng SQLite trong volume `n8n_data`. Dữ liệu **sống qua restart/reboot** nhưng **bị xoá khi bạn bấm Redeploy** (pipeline chạy `compose down -v` + clone lại source). Bản persistent thật sẽ có ở bản cập nhật sau (mount data ra ngoài thư mục bị wipe).

Deploy 1-click qua trang **Templates** của tinhgon. Platform tự cấp domain HTTPS + routing.
