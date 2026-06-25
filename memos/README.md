# 📝 Memos

Ghi chú nhanh kiểu dòng thời gian (Markdown), nhẹ, tự host.

- **Ảnh:** `neosmemo/memos:stable`
- **Cổng nội bộ:** 5230
- **dbNeed:** sqlite-embed

> ⚠ **Lưu ý dữ liệu:** app dùng SQLite trong volume `memos_data`. Dữ liệu **sống qua restart/reboot** nhưng **bị xoá khi bạn bấm Redeploy** (pipeline chạy `compose down -v` + clone lại source). Bản persistent thật sẽ có ở bản cập nhật sau (mount data ra ngoài thư mục bị wipe).

Deploy 1-click qua trang **Templates** của tinhgon. Platform tự cấp domain HTTPS + routing.
