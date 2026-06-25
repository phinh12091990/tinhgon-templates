# 📰 FreshRSS

Trình đọc RSS tự host, nhẹ, hỗ trợ nhiều người dùng + API cho app di động.

- **Ảnh:** `freshrss/freshrss:latest`
- **Cổng nội bộ:** 80
- **dbNeed:** sqlite-embed

> ⚠ **Lưu ý dữ liệu:** app dùng SQLite trong volume `freshrss_data`. Dữ liệu **sống qua restart/reboot** nhưng **bị xoá khi bạn bấm Redeploy** (pipeline chạy `compose down -v` + clone lại source). Bản persistent thật sẽ có ở bản cập nhật sau (mount data ra ngoài thư mục bị wipe).

Deploy 1-click qua trang **Templates** của tinhgon. Platform tự cấp domain HTTPS + routing.
