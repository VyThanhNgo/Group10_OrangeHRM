# Chạy 1 thành viên: .\scripts\run_member.ps1 01   (01=Vy, 02=Như, 03=Hân, 04=Châu, 05=Trân)
param([Parameter(Mandatory=$true)][string]$Id)
$dir = Get-ChildItem tests -Directory | Where-Object { $_.Name -like "$Id`_*" } | Select-Object -First 1
if (-not $dir) { Write-Error "Không tìm thấy thư mục tests/$Id`_*"; exit 1 }
New-Item -ItemType Directory -Force reports | Out-Null
pytest $dir.FullName -v --browser chromium --html="reports/report_$Id.html" --self-contained-html `
  --junitxml="reports/results_$Id.xml" --screenshot=on --video=retain-on-failure --output="screenshots/$Id"
