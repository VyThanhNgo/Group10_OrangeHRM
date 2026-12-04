# Chạy toàn bộ Test Suite (PowerShell, chạy từ thư mục gốc repo)
New-Item -ItemType Directory -Force reports | Out-Null
pytest tests -v --browser chromium `
  --html=reports/report.html --self-contained-html `
  --junitxml=reports/results.xml `
  --screenshot=on --video=retain-on-failure --output=screenshots `
  --reruns 1 --reruns-delay 3 *>&1 | Tee-Object reports/run.log
