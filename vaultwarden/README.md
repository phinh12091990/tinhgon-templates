# 🔐 Vaultwarden

Máy chủ quản lý mật khẩu tương thích Bitwarden, nhẹ, viết bằng Rust.

- **Ảnh:** `vaultwarden/server:latest`
- **Cổng nội bộ:** 80
- **dbNeed:** sqlite-embed

**Admin panel:** truy cập `/admin` với `ADMIN_TOKEN` bạn đặt khi deploy.

> ⚠ **Lưu ý dữ liệu:** app dùng SQLite trong volume `vw_data`. Dữ liệu **sống qua restart/reboot** nhưng **bị xoá khi bạn bấm Redeploy** (pipeline chạy `compose down -v` + clone lại source). Bản persistent thật sẽ có ở bản cập nhật sau (mount data ra ngoài thư mục bị wipe).

Deploy 1-click qua trang **Templates** của tinhgon. Platform tự cấp domain HTTPS + routing.
