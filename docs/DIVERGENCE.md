# Divergence

| 路徑 | 類型 | 原因 |
| --- | --- | --- |
| `.github/workflows/deploy.yml` | 修改 | 改為 `workflow_dispatch` 手動觸發，Actions 升版並為 Pages actions 加註 freshness-hold |
| `README.md` | 微調 | 頂部新增 fork 資訊與英文摘要連結；第 331 行修正上游失效相對連結 `examples/README.md`（上游未附） |
| `package-lock.json` | 修改 | 開發套件升到有安全修正的版本（2026-12-30，見 `DECISIONS.md`） |
| `.gitignore` | 擴充 | 忽略 Python 快取與維護報告檔 |
| `AGENTS.md`、`FORK.md`、`NOTICE.md`、`ROADMAP.md`、`CONTRIBUTING.md`、`SECURITY.md`、`REVIEW.md`、`README.en.md`、`docs/`、`tools/`、`tests_fork/`、`.cursor/`、`.github/` | 新增 | 艦隊標準維護骨架與 Windows CI |

`src/`、`tests/`、`package.json` 與 `vite.config.ts` 均未改動。
