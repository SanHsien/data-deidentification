# REVIEW.md

## 2026-12-29 初次 Fork 安全與相容性覆核

- **基準版本**：`dean9703111/data-deidentification` `main` `a2b4b82af36a7b04f50ad2ab486e23fe8d7e4f13`（PR 0、issue 3）
- **授權**：`MIT`（Dean Lin，見 [`LICENSE`](LICENSE)）
- **Windows 11 實測**：
  - `npm ci` 成功（`151` packages；`npm audit` 回報既有上游鎖檔 `10` 項漏洞：2 moderate、7 high、1 critical，已於 2026-12-30 更新鎖檔修正）。
  - `npm run build`（`tsc --noEmit && vite build`）`409ms` 成功。
  - 本機 Node `v26.12.1` 需加 `--no-experimental-webstorage` 避免 Node 26 stub `localStorage` 覆蓋 jsdom（已內建於 `tools/dev_check.ps1`；CI 使用 Node 22）。
- **部署 workflow**：上游 `deploy.yml` 改為 `workflow_dispatch` 手動觸發（`upload-pages-artifact`/`deploy-pages` 標記 `# freshness-hold:`）。
