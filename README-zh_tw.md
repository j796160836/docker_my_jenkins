# Jenkins image suite

客製化的 Jenkins LTS 映像檔（測試用），內建 Docker CLI 與精選外掛集合，並以 Docker Compose 包裝，一行指令即可啟動。

[English](./README.md) | 繁體中文

## 特色

- 基底映像檔：`jenkins/jenkins:2.555.2-lts-jdk21`
- 容器內已安裝 Docker CLI、Buildx 與 Compose plugin，並掛載主機 Docker socket，pipeline 可直接建構與執行容器
- 已停用初始設定精靈（`-Djenkins.install.runSetupWizard=false`），方便自動化佈署
- 使用命名 volume `jenkins_home`，工作、憑證與外掛狀態在容器重建後仍會保留
- 設定 log rotation（2 個檔案 × 2 MB），避免日誌無限成長

## 預先安裝的外掛

| 外掛 | 用途 |
| --- | --- |
| `workflow-aggregator` | Pipeline（Jenkinsfile）支援 |
| `git`、`git-client` | Git 原始碼整合 |
| `docker-workflow` | Pipeline 中的 `docker` DSL |
| `credentials-binding`、`plain-credentials`、`ssh-credentials` | 憑證管理 |
| `schedule-build` | 排程後續建構 |
| `ldap`、`active-directory` | 企業帳號驗證 |
| `mailer`、`email-ext` | 郵件通知 |
| `http_request` | Pipeline 中發送 HTTP 請求 |
| `ws-cleanup` | 工作目錄清理 |
| `hashicorp-vault-plugin` | HashiCorp Vault 機敏資料整合 |

## 環境需求

- Docker Engine 20.10 以上
- Docker Compose v2
- 主機需可使用 `8080`（網頁介面）與 `50000`（inbound agent）連接埠

## 快速開始

```bash
# 建構映像檔並在背景啟動 Jenkins
docker compose up -d --build

# 持續觀看 log
docker compose logs -f
```

開啟瀏覽器並前往 <http://localhost:8080>。由於已停用初始設定精靈，Jenkins 會直接進入主控台，**請在對外開放前先設定管理員帳號與權限機制**。

## 常用指令

```bash
# 停止容器
docker compose down

# 修改 Dockerfile 後重新建構
docker compose up -d --build

# 進入運行中容器的 shell
docker compose exec jenkins bash

# 確認容器內 Docker CLI 可連線到主機 daemon
docker compose exec jenkins docker version
```

## 安全注意事項

- 容器以 `root` 使用者執行，以便存取 `/var/run/docker.sock`。掛載主機 Docker socket 等同於把主機 root 權限交給容器，請僅在可信任的環境使用此映像檔。
- 初始設定精靈已停用，將 Jenkins 對外開放前，請務必先設定驗證機制與授權策略。

## 檔案結構

```
.
├── Dockerfile           # Jenkins LTS + Docker CLI + 外掛安裝
├── docker-compose.yml   # 服務、volume、連接埠設定
├── README.md            # 英文版說明
└── README-zh_tw.md      # 本檔案（繁體中文版）
```

## 免責聲明

本映像檔組合**僅供測試與評估用途**，以「現狀」（as-is）方式提供，不附帶任何形式的擔保。作者不保證其安全性、穩定性、是否適合正式環境使用，亦不保證符合任何法律、法規、標準或第三方授權條款。

使用者應自行負責：

- 使用前審閱 Dockerfile、外掛與相依套件
- 對所部署的 Jenkins 進行強化、修補與營運管理
- 遵守適用於自身環境的安全、隱私、授權與法規義務（例如個資保護法、內部資安政策、所搭載開源外掛的授權條款等）
- 因使用本映像檔而造成的任何損害、資料遺失或法律責任

使用本專案即表示您同意作者**不對因使用本專案而產生之任何後果負責**。

---

License: MIT