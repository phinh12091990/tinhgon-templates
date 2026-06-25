# 🧠 Trilium Notes

Ứng dụng ghi chú phân cấp dạng cây, mạnh cho xây dựng cơ sở tri thức cá nhân.

- **Ảnh:** `zadam/trilium:latest`
- **Cổng nội bộ:** 8080
- **dbNeed:** sqlite-embed

> ⚠ **Lưu ý dữ liệu:** app dùng SQLite trong volume `trilium_data`. Dữ liệu **sống qua restart/reboot** nhưng **bị xoá khi bạn bấm Redeploy** (pipeline chạy `compose down -v` + clone lại source). Bản persistent thật sẽ có ở bản cập nhật sau (mount data ra ngoài thư mục bị wipe).

Deploy 1-click qua trang **Templates** của tinhgon. Platform tự cấp domain HTTPS + routing.
