# Decisions

## 2026-12-29：建立 Windows-first 維護 Fork

- 補齊台灣 PDF／DOCX／XLSX 純前端離線脫敏缺口，並將 `deploy.yml` 改為手動觸發以避免未配置 Pages 紅燈。
- `jsdom`、`pdfjs-dist`、`puppeteer-core`、`vitest` 等上游 `package.json` 下限採誠實延後（`.github/dependency-deferrals.json` + `dependabot.yml` ignore），不盲改上游宣告。
- 本機 Node 26 執行 Vitest 需 `--no-experimental-webstorage`；於 `tools/dev_check.ps1` 自動偵測 Node >= 25 套用，不改動上游 `tests/`。

## 2026-12-30：只更新鎖檔，修掉開發套件的已知漏洞

- `package-lock.json` 升到修正版：vite 8.4.6、vitest 與 `@vitest/mocker` 4.1.12、undici 7.30.5、source-map-js 1.3.0，並以 `npm audit fix` 補上 ws、zod 等間接套件。`package.json` 的上游下限不變，因為原本的範圍已容許這些版本。
- 取代 Dependabot PR #1 到 #4；PR #3、#4 另外抬高了 `package.json` 下限，這裡不採用。
- CodeQL #1（`tests/helpers/xlsx-builder.ts`）不改程式：它在測試裡用固定字串組試算表 XML，不處理外部輸入，也不進產品。
- 重審條件：這個 helper 開始接收外部輸入時。

## 2026-12-30：減少不必要的 Actions 執行

維護者有 fork 因為推送時執行太多流程而被 GitHub 停用 Actions。本 fork 改為：只改維護紀錄的推送不跑 CI，只改文件的推送不跑 CodeQL。PR、排程與手動執行不變，所以必過檢查不受影響。維護紀錄的連結由推送前的本機檢查把關。

**重審條件**：文件類修改弄壞檢查卻沒被發現時。
