# 📈 Uptime Kuma

Theo dõi uptime website/API/cổng, gửi cảnh báo, trang status đẹp.

- **Ảnh:** `louislam/uptime-kuma:1`
- **Cổng nội bộ:** 3001
- **dbNeed:** sqlite-embed

> ⚠ **Lưu ý dữ liệu:** app dùng SQLite trong volume `kuma_data`. Dữ liệu **sống qua restart/reboot** nhưng **bị xoá khi bạn bấm Redeploy** (pipeline chạy `compose down -v` + clone lại source). Bản persistent thật sẽ có ở bản cập nhật sau (mount data ra ngoài thư mục bị wipe).

Deploy 1-click qua trang **Templates** của tinhgon. Platform tự cấp domain HTTPS + routing.
