# 🔖 Linkding

Quản lý bookmark tự host, gọn nhẹ, có tag + tìm kiếm + import/export.

- **Ảnh:** `sissbruecker/linkding:latest`
- **Cổng nội bộ:** 9090
- **dbNeed:** sqlite-embed

**Đăng nhập:** dùng `LD_SUPERUSER_NAME` / `LD_SUPERUSER_PASSWORD` đã đặt khi deploy.

> ⚠ **Lưu ý dữ liệu:** app dùng SQLite trong volume `linkding_data`. Dữ liệu **sống qua restart/reboot** nhưng **bị xoá khi bạn bấm Redeploy** (pipeline chạy `compose down -v` + clone lại source). Bản persistent thật sẽ có ở bản cập nhật sau (mount data ra ngoài thư mục bị wipe).

Deploy 1-click qua trang **Templates** của tinhgon. Platform tự cấp domain HTTPS + routing.
