# Test Execution Report – Nhóm 10 – OrangeHRM
Website: https://opensource-demo.orangehrmlive.com · Công cụ: Python + Playwright + Pytest (Chromium) · Ngày: 03/12/2026

## 1. Hai lần chạy Full Suite
| | Run A (report.html) | Run C (log console) |
|---|---|---|
| Test thu thập | 513 record | 441 TC |
| Thực thi | 219 (189 Pass, 27 Fail, 3 XFail) | 441 (238 Pass, 139 Fail, 61 Error, 3 XFail) |
| Skipped | 294 (thiếu tài khoản/dữ liệu tiền đề) | 0 |
| Thời gian | 01:06:27 | 03:21:37 |
| Pass rate | 189/(189+27) = **87,5%** | 238/(238+139+61) = **54,3%** |

Run C là lần đầu thực thi đủ 441 TC; kết quả thấp do lỗi môi trường/tích hợp (xem `INTEGRATION_ISSUES.md`), **không** có nghĩa website có 200 defect. **Điền số liệu Run D (lần chạy chuẩn sau sửa lỗi) vào đây trước khi nộp.**

## 2. Run C theo module
| Module | TC | Pass | Fail | Error | XFail |
|---|---|---|---|---|---|
| Admin (Vy) | 85 | 53 | 4 | 25 | 3 |
| PIM (Như) | 90 | 77 | 13 | 0 | 0 |
| Leave (Hân) | 90 | 49 | 41 | 0 | 0 |
| Time (Châu) | 88 | 17 | 35 | 36 | 0 |
| Recruitment (Trân) | 88 | 42 | 46 | 0 | 0 |
| **Tổng** | **441** | **238** | **139** | **61** | **3** |

## 3. Phân tích Fail
Phân tích chi tiết 27 Fail của Run A: sheet "Phân tích Fail" trong file test case (10 locator, 9 tiền đề, 2 dữ liệu, 2 kỳ vọng script, 1 nghi lỗi website, 3 cần xác minh). Phân tích Run C: sheet "Phân tích Run C" trong `Group10_Lead_Tracker.xlsx`.

## 4. Flaky test
Cùng một test pass ở Run A nhưng fail ở Run C (đặc biệt Admin CATALOG, Time SearchTimesheet) được xem là nghi flaky/môi trường; xác nhận bằng chạy lại ≥3 lần và ghi tỷ lệ.
