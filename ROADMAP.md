# 路線圖

> 本 repo 後續工作的單一真相源。做完一項，就在同一個 commit 刪掉那一列；新工作只加在這裡。

## 現況

`2026-12-29` fork 自 `dean9703111/data-deidentification`（`main` `a2b4b82af36a`，PR 0，issue 3），完成 Windows CI（Node 22 + 372 tests + Vite build）、CodeQL、依賴延後與上游三水位追蹤。

## 近期：可以直接動手

| 項目 | 為什麼 | 驗收方式 | 建議執行者 | 證據 |
| --- | --- | --- | --- | --- |

## 中期：等條件成立再做

| 項目 | 觸發條件 | 驗收方式 | 建議執行者 | 證據 |
| --- | --- | --- | --- | --- |
| 評估升版 `jsdom`、`pdfjs-dist`、`puppeteer-core`、`vitest` 等 major 依賴 | `.github/dependency-deferrals.json` 到期（2027-01-29）或 npm 超過 `deferredLatest` | `npm test`（372 tests）與 `npm run build` 在 Windows 全綠後再移除 deferral／ignore | 維護者 | `.github/dependency-deferrals.json` |
| 檢查 `npm audit` 報告的既有上游相依漏洞 | 決定在本 fork 主動修補或等上游更新 | 更新後 `npm test` 與 `npm run build` 全綠 | 維護者 | `REVIEW.md` |

## 刻意不做

| 不做什麼 | 理由 | 什麼情況下重新考慮 |
| --- | --- | --- |
| 在 fork push 時自動部署 GitHub Pages | 未配置本 fork 專屬 Pages 環境，自動部署只會產生紅燈 | 決定啟用本 fork 的 GitHub Pages |

## 維護方式

自有 fork，直推 `main`。改動後跑 `pwsh -NoProfile -File tools/dev_check.ps1`。
