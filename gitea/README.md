# 🍵 Gitea

Máy chủ Git tự host nhẹ (giống GitHub thu nhỏ): repo, issue, PR, wiki.

- **Ảnh:** `gitea/gitea:latest`
- **Cổng nội bộ:** 3000
- **dbNeed:** sqlite-embed

> ⚠ **Lưu ý dữ liệu:** app dùng SQLite trong volume `gitea_data`. Dữ liệu **sống qua restart/reboot** nhưng **bị xoá khi bạn bấm Redeploy** (pipeline chạy `compose down -v` + clone lại source). Bản persistent thật sẽ có ở bản cập nhật sau (mount data ra ngoài thư mục bị wipe).

Deploy 1-click qua trang **Templates** của tinhgon. Platform tự cấp domain HTTPS + routing.
