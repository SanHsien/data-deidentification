# Development

需要 Node.js 22+（Node 25+ 由 `tools/dev_check.ps1` 自動處理 `localStorage` 旗標）、Python 3.11+ 與 PowerShell 7。

```powershell
npm ci
pwsh -NoProfile -File tools/dev_check.ps1
python tools/check_upstream_updates.py --strict
python tools/check_dependency_freshness.py --output (Join-Path $env:TEMP 'dd-fresh.md')
```
