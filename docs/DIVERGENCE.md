# 分岔登記表

本檔登記本 fork（`SanHsien/data-deidentification`）對**上游持有檔案**的每一筆修改——上游原本就有這個檔案，本 fork 動了它。新增的維護檔案（上游沒有對應版本）不算分岔，清單見 [`FORK.md`](../FORK.md)。

本表由 [`tools/check_divergence.py`](../tools/check_divergence.py) 機器強制檢查（已接入 `tools/dev_check.ps1`、`ci.yml` 與 `upstream-check.yml`）：改動任何上游檔案必須在此補列，還原或與上游一致時移除該列，每列固定 5 欄。

| 上游檔案 | 上游原狀 | 本 fork 狀態 | 為什麼分岔 | 跟進上游時怎麼處理 |
| --- | --- | --- | --- | --- |
| `.github/workflows/deploy.yml` | 每次 push `main` 自動測試、建置並部署到 GitHub Pages；Actions 使用浮動 tag（`v3`/`v4`）。 | 改為僅 `workflow_dispatch` 手動觸發；全數 Actions 均釘住 commit SHA（Pages actions 保留 `# freshness-hold:`）並補上 `timeout-minutes`（15／10）。 | 本 fork 未啟用自動部署 GitHub Pages，push 自動部署只會產生紅燈；補齊 supply-chain pin 與逾時上限。 | 上游更新 `deploy.yml` 時保留 `workflow_dispatch` 觸發、pinned SHA 與 `timeout-minutes`，其餘建置步驟視需要合併。 |
| `.gitignore` | 忽略 `node_modules`、`dist`、`.DS_Store`、`*.local`。 | 尾端新增 `# Fork maintenance` 區塊（`.venv/`、`.pytest_cache/`、`.ruff_cache/`、`__pycache__/`、`*.py[cod]`、`upstream-review-report.md`、`dependency-freshness-report.md`）。 | 維護工具與測試會產生 Python／ruff 快取與兩份報告檔，不應入版控。 | 上游新增忽略規則時合併在 fork 區塊之上，保留 `# Fork maintenance` 區塊。 |
| `README.md` | 繁中產品說明；第 331 行原連至 `examples/README.md`。 | 頂部新增 fork 資訊與 `README.en.md` 連結；第 331 行移除上游未附的失效連結 `examples/README.md`。 | 公開標明來源與英文摘要入口；修正維護連結檢查抓到的上游斷鏈。 | 上游更新正文時人工合併，保留頂部 fork 區塊；若上游補上 `examples/README.md` 再還原第 331 行連結。 |
| `package-lock.json` | 上游基準 `a2b4b82` 之 npm 鎖檔。 | `5a6dd09` 更新至修補後之開發依賴版本（解決部分既有漏洞）。 | 啟用 Dependabot 告警後修補既有漏洞；維持 `npm ci` 與 372 項測試全綠。 | 上游更新 `package.json`／鎖檔時，以本 fork 鎖檔為底重新 `npm install` 並跑 `npm audit` 與 `dev_check.ps1`，不可盲目整檔覆蓋。 |
| `tests/helpers/xlsx-builder.ts` | `esc()` 僅轉義 `&`、`<`、`>`，未轉義 `"` 與 `'`。 | 補齊 `"` → `&quot;`、`'` → `&apos;` 屬性轉義。 | 修復 CodeQL Alert #1（`js/incomplete-html-attribute-sanitization`，`sheet name="..."` 屬性未轉義引號）。 | 上游補齊相同引號轉義後即可移除本分岔列並採用上游版本。 |
| `tests/integration/roundtrip-xlsx.test.ts` | 上游基準 `a2b4b82` 之 xlsx round-trip 整合測試。 | 新增含單引號與雙引號工作表名稱（`個案"清單"'A'`）之往返解析回歸測試。 | 驗證 `tests/helpers/xlsx-builder.ts` 的引號轉義修復不會破壞 XML 解析與工作表名稱還原。 | 上游補齊對應測試後可併回或移除重複測試。 |
