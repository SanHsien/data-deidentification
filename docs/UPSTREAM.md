# Upstream Sync

- 上游：`https://github.com/dean9703111/data-deidentification.git`（`main`）
- 基準水位：見 [`tools/upstream_baseline.json`](../tools/upstream_baseline.json)

同步步驟：

1. 執行 `python tools/check_upstream_updates.py --strict` 檢查上游 commit／PR／issue。
2. 逐筆審查差異後以 `git merge` 同步（保留 `.github/workflows/deploy.yml` 改動）。
3. 執行 `pwsh -NoProfile -File tools/dev_check.ps1` 並更新 `docs/DECISIONS.md` 與 `tools/upstream_baseline.json`。
