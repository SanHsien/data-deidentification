# REVIEW.md

## 2026-12-29 初次 Fork 安全與相容性覆核

- **基準版本**：`dean9703111/data-deidentification` `main` `a2b4b82af36a7b04f50ad2ab486e23fe8d7e4f13`（PR 0、issue 3）
- **授權**：`MIT`（Dean Lin，見 [`LICENSE`](LICENSE)）
- **Windows 11 實測**：
  - `npm ci` 成功（`151` packages；`npm audit` 回報既有上游鎖檔 `10` 項漏洞：2 moderate、7 high、1 critical，已於 2026-12-30 更新鎖檔修正）。
  - `npm run build`（`tsc --noEmit && vite build`）`409ms` 成功。
  - 本機 Node `v26.12.1` 需加 `--no-experimental-webstorage` 避免 Node 26 stub `localStorage` 覆蓋 jsdom（已內建於 `tools/dev_check.ps1`；CI 使用 Node 22）。
- **部署 workflow**：上游 `deploy.yml` 改為 `workflow_dispatch` 手動觸發（`upload-pages-artifact`/`deploy-pages` 標記 `# freshness-hold:`）。

## 2026-12-30 深度程式碼、安全與維護審查

### 已發現並修復項目

- **[Medium] CodeQL Alert #1 — XML 屬性引號未轉義**（`tests/helpers/xlsx-builder.ts:19-21`、`tests/integration/roundtrip-xlsx.test.ts`）
  - 規則：`js/incomplete-html-attribute-sanitization`。`esc()` 原僅轉義 `&`、`<`、`>`，在 `<sheet name="${esc(s.name)}" ...>` 屬性中未轉義 `"` 與 `'`。
  - 修法：補齊 `"` → `&quot;`、`'` → `&apos;`，並新增含單雙引號工作表名稱（`個案"清單"'A'`）之往返解析回歸測試；兩檔均已登記於 `docs/DIVERGENCE.md`。
  - 狀態：**Fixed in `49fc820` (`2026-12-30`)**
- **[Low] 手動部署 Workflow 未釘住 Actions SHA 且缺逾時上限**（`.github/workflows/deploy.yml:16-41`）
  - `upload-pages-artifact@v3` 與 `deploy-pages@v4` 原使用浮動 tag，且 `test-and-build`／`deploy` 缺少 `timeout-minutes`。
  - 修法：改釘官方 commit SHA（`56afc609e74202658d3ffba0e8f6dda462b719fa` 與 `d6db90164ac5ed86f2b6aed7e0febac5b3c0c03e`），保留 `# freshness-hold:` 政策註解，並補上 `timeout-minutes: 15`／`10`；同步更新 `docs/DIVERGENCE.md`。
  - 狀態：**Fixed in `49fc820` (`2026-12-30`)**
- **[Low] 維護工具邊界與 lint 問題**（`tools/check_links.py`、`tools/check_divergence.py`、`.gitignore`、`tests_fork/test_fork_tools.py`）
  - `check_links.py` 未忽略 fenced code block 內的範例連結、圖片語法會同時命中 `LINK_PATTERN` 與 `IMAGE_PATTERN` 導致重複計數，且 docstring 誤植 `skills/`。
  - `check_divergence.py` 有 5 項 `ruff` 告警（`PLW1510`、`FURB188` ×2、`ISC004`、`FURB105`）。
  - `.gitignore` 漏列 `.ruff_cache/`。
  - 修法：補上 `_FENCED_CODE_RE` 與負向回顧 `(?<!\!)`、修正 docstring、清零上述 5 項 `ruff` 告警、`.gitignore` 補 `.ruff_cache/`（已同步 `docs/DIVERGENCE.md`），並新增 fenced code block、壞圖單次計數與 `check_links.main()` 回歸測試。
  - 狀態：**Fixed in `49fc820` (`2026-12-30`)**

### 上游既有風險與維持原狀之設計邊界

- **CSV 公式注入（`src/core/csv.ts`）**：`serializeMapping()` 依 RFC 4180 引號轉義，但未針對 `=`、`+`、`-`、`@` 開頭儲存格做前綴防護；因 CSV 同時供本工具 `parseMapping()` 精確還原原文，不可任意改寫欄位內容，維持原狀並提醒避免在啟用公式執行的試算表直接開啟外部來源對照表。
- **自訂 Regex ReDoS 風險（`src/core/pattern-store.ts:56`）**：`validateRegex()` 僅檢查語法與空字串比對，未限制災難性回溯；工具屬純前端單機執行，規則來自使用者本機 `localStorage`，暫維持上游行為。
- **DOM SVG 插入（`src/main.ts:105`）**：`a.innerHTML = icon` 僅寫入靜態內建圖示常數，無外部不可信資料流入。
- **無 CSP Header／Meta（`index.html`）**：上游設計支援離線與 `file://` 直接開啟，且內含 JSON-LD 與 Tesseract WASM Worker，未擅自加入 CSP 以免破壞上游相容性。
- **既有工具 `ruff` 提醒**：`tools/check_dependency_freshness.py` 與 `tools/check_upstream_updates.py` 仍有非本次範圍之風格告警（`RUF100`、`RUF007`、`BLE001` 等），未影響執行與測試。

### 驗證紀錄（`2026-12-30`）

- `pwsh -NoProfile -File tools/dev_check.ps1`：Vitest `33 passed (33)` / `373 passed (373)`、`npm run build` 成功（`627ms`）、`check_links.py` `15` 份文件 `0` 缺檔、`check_divergence.py` `6/6` 相符、`tests_fork` `6` 項全過。
- `python -m ruff check tools/check_links.py tools/check_divergence.py tests_fork/test_fork_tools.py`：`All checks passed!`
- `cp1252` 模擬（`PYTHONIOENCODING=cp1252`、`PYTHONUTF8=0`）：`check_links.py` 與 `check_divergence.py` 均 exit `0`。
- `python tools/check_dependency_freshness.py`：exit `0`，`deploy.yml` 兩條 `# freshness-hold:` 正常識別，4 項已延後套件狀態不變。
- 遠端告警狀態（修復前基準）：Dependabot open alerts `0`、Code Scanning open alerts `1`（Alert #1，待 push 後由 CodeQL 覆核關閉）。
