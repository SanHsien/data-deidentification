# AGENTS.md

本 repo 是 [`dean9703111/data-deidentification`](https://github.com/dean9703111/data-deidentification) 的 Windows-first 維護 fork（`SanHsien/data-deidentification`）。專案指令檔只放本檔，不建 `CLAUDE.md`、`GEMINI.md`。

## 鐵律

1. **維持 100% 本機離線運算**：不新增外部 API 上傳、遙測或第三方追蹤。
2. **只推 `SanHsien/data-deidentification`**：不對上游推送或開 PR。
3. **保護上游產品碼與 `tests/`**：fork 維護合約測試放 `tests_fork/`（與 Vitest 的 `tests/` 隔離）；任何對上游檔案的修改（如 `.github/workflows/deploy.yml`）均須記在 `docs/DIVERGENCE.md`。
4. **Windows Node 25+ 相容**：Node 25+ 預設啟用的 stub `localStorage` 會覆蓋 jsdom，`tools/dev_check.ps1` 會自動加上 `--no-experimental-webstorage`；CI 維持 Node 22。
5. **驗證**：`pwsh -NoProfile -File tools/dev_check.ps1`。
