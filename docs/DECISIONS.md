# Decisions

## 2026-12-29：建立 Windows-first 維護 Fork

- 補齊台灣 PDF／DOCX／XLSX 純前端離線脫敏缺口，並將 `deploy.yml` 改為手動觸發以避免未配置 Pages 紅燈。
- `jsdom`、`pdfjs-dist`、`puppeteer-core`、`vitest` 等上游 `package.json` 下限採誠實延後（`.github/dependency-deferrals.json` + `dependabot.yml` ignore），不盲改上游宣告。
- 本機 Node 26 執行 Vitest 需 `--no-experimental-webstorage`；於 `tools/dev_check.ps1` 自動偵測 Node >= 25 套用，不改動上游 `tests/`。
