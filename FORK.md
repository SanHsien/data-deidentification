# Fork 維護說明

本 repo fork 自 [`dean9703111/data-deidentification`](https://github.com/dean9703111/data-deidentification)，沿用 MIT License（Dean Lin）與完整 Git 歷史。

## 為什麼維護 fork

- 補齊台灣 PDF／DOCX／XLSX 辦公文件的純前端離線個資脫敏工具。
- 補齊 Windows-first CI（Node 22 + Vitest + Vite build）、CodeQL、依賴新鮮度追蹤、上游三水位檢查與 Dependabot。

## 與上游的差異

| 項目 | 類型 | 說明 |
| --- | --- | --- |
| `.github/workflows/deploy.yml` | 修改 | 改為僅 `workflow_dispatch` 手動觸發，避免 fork 推送時對未啟用 Pages 部署失敗 |
| `README.md` | 微調 | 頂部加上 fork 資訊與英文摘要連結，保留上游正文 |
| `.gitignore` | 微調 | 附加維護快取與報告檔忽略規則 |
| `AGENTS.md`、`FORK.md`、`NOTICE.md`、`ROADMAP.md`、`CONTRIBUTING.md`、`SECURITY.md`、`REVIEW.md`、`CODE_OF_CONDUCT.md`、`README.en.md`、`.gitattributes`、`.editorconfig`、`pyproject.toml`、`docs/{DECISIONS,DEVELOPMENT,UPSTREAM,DIVERGENCE}.md`、`tools/`、`tests_fork/`、`.cursor/`、`.github/`（含 `ISSUE_TEMPLATE/config.yml` 與 `pull_request_template.md`） | 新增 | 艦隊標準維護骨架、分岔登記檢查與 Windows CI |
