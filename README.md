# tinhgon Templates registry

Bộ template 1-click deploy cho nền tảng **tinhgon** (Phương án B — *monorepo + subdir*).
Mỗi app là 1 thư mục con: `tinhgon.template.json` (metadata) + `docker-compose.yml` (image-mode).

## Cấu trúc
```
catalog.json            # index nhẹ (platform fetch URL này)
<slug>/
  tinhgon.template.json # metadata chi tiết (repo/tag/subdir/dbNeed/envSpec...)
  docker-compose.yml    # image-mode: platform PULL ảnh, tự inject Traefik + tensorship-net
  README.md
```

## Danh sách (14 app — MVP)
| App | slug | dbNeed | image | cổng |
|---|---|---|---|---|
| 🧪 Whoami (test) | `whoami` | none | `traefik/whoami:latest` | 80 |
| 🛠️ IT-Tools | `it-tools` | none | `corentinth/it-tools:latest` | 80 |
| 📄 Stirling PDF | `stirling-pdf` | none | `frooodle/s-pdf:latest` | 8080 |
| ✏️ Excalidraw | `excalidraw` | none | `excalidraw/excalidraw:latest` | 80 |
| 🔬 CyberChef | `cyberchef` | none | `mpepping/cyberchef:latest` | 8000 |
| 🚀 LibreSpeed | `librespeed` | none | `ghcr.io/librespeed/speedtest:latest` | 80 |
| 📈 Uptime Kuma | `uptime-kuma` | sqlite-embed | `louislam/uptime-kuma:1` | 3001 |
| 🔐 Vaultwarden | `vaultwarden` | sqlite-embed | `vaultwarden/server:latest` | 80 |
| 🍵 Gitea | `gitea` | sqlite-embed | `gitea/gitea:latest` | 3000 |
| 📝 Memos | `memos` | sqlite-embed | `neosmemo/memos:stable` | 5230 |
| 🔖 Linkding | `linkding` | sqlite-embed | `sissbruecker/linkding:latest` | 9090 |
| 🔗 n8n | `n8n` | sqlite-embed | `n8nio/n8n:latest` | 5678 |
| 🧠 Trilium Notes | `trilium` | sqlite-embed | `zadam/trilium:latest` | 8080 |
| 📰 FreshRSS | `freshrss` | sqlite-embed | `freshrss/freshrss:latest` | 80 |

## Quy ước compose (BẮT BUỘC)
- Service tên `app`, dùng `image:` (KHÔNG `build:`) → platform tự nhận **image-mode** và PULL.
- Có `ports: ["P:P"]` — host-side bị strip; **container-side P** là cổng Traefik route tới.
- **KHÔNG** khai `traefik.*` labels / network `tensorship-net` / `container_name` — platform tự inject/strip.
- sqlite → 1 **named volume**. ⚠ Volume bị `compose down -v` xoá khi **Redeploy** (sống qua restart/reboot).

## Version (immutable tag)
catalog + nội dung template đọc tại tag **`v1`**. Thêm/sửa template:
1. Commit thay đổi lên `main`.
2. `git tag -f v1 && git push -f origin v1` (hoặc bump `v2` rồi đổi `Templates:CatalogUrl`).

## Cấu hình platform
Đặt biến môi trường (hoặc appsettings) trên TensorshipApi:
```
Templates__CatalogUrl=https://raw.githubusercontent.com/<ORG>/<REPO>/v1/catalog.json
```
Mặc định trỏ tới `https://github.com/tinhgon-templates/templates` @ `v1`. Đổi `<ORG>/<REPO>` cho khớp repo bạn tạo.

## Tạo repo nhanh
Xem `setup.sh` (dùng GitHub CLI `gh`): tạo repo + push + tag `v1` + in ra URL cần cấu hình.
