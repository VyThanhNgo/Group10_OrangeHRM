# Software Testing – Nhóm 10 – OrangeHRM

## 1. Project Overview
Dự án kiểm thử website **OrangeHRM 5.x Live Demo** (https://opensource-demo.orangehrmlive.com, tài khoản demo `Admin / admin123`).
Phạm vi: **5 module, 15 chức năng, 441 test case**, kiểm thử thủ công + tự động hóa (Python, Playwright, Pytest), ghi nhận **49 defect**.

## 2. Thành viên
| Thành viên | MSSV | Module | Chức năng | Thư mục script |
|---|---|---|---|---|
| Ngô Thanh Vy | 23130393 | Admin | F13–F15 | `tests/01_Ngo_Thanh_Vy_Admin` |
| Phan Thị Huỳnh Như | 23130224 | PIM | F01–F03 | `tests/02_Phan_Thi_Huynh_Nhu_PIM` |
| Nguyễn Gia Hân | 23130089 | Leave | F04–F06 | `tests/03_Nguyen_Gia_Han_Leave` |
| Nguyễn Thị Hồng Châu | 23130029 | Time | F07–F09 | `tests/04_Nguyen_Thi_Hong_Chau_Time` |
| Huỳnh Thị Ngọc Trân | 23130342 | Recruitment | F10–F12 | `tests/05_Huynh_Thi_Ngoc_Tran_Recruitment` |

## 3. Công nghệ
Python 3.10+, Playwright (Chromium), Pytest, pytest-html, pytest-rerunfailures, Git/GitHub, Excel/Google Sheets.

## 4. Cấu trúc thư mục
```
├── group10.txt          # link tài liệu của nhóm
├── README.md  .gitignore  requirements.txt
├── tests/               # script từng thành viên (+ phần dùng chung)
├── test-data/           # file upload mẫu (pdf/docx…)
├── reports/             # report.html, results.xml, run.log
├── screenshots/         # screenshot & video khi chạy
├── docs/                # Git workflow, báo cáo thực thi, lỗi tích hợp
└── scripts/             # run_all.ps1, run_member.ps1
```
Tên bắt buộc theo Assignment 8: `Automation Testing Project - Group 10`, `Test Report - Group 10`, `Envidence - Group10` – khi nộp, đổi tên thư mục tương ứng (tests/…, reports/, screenshots/).

## 5. Cài đặt
```powershell
git clone <REPO_URL>; cd <REPO>
python -m venv .venv; .\.venv\Scripts\Activate.ps1
pip install -r requirements.txt
playwright install chromium
```
Cần Internet (website thật). Demo dùng chung nên có thể chậm hoặc bị reset dữ liệu.

## 6. Chạy test
- Toàn bộ Suite: `.\scripts\run_all.ps1`
- Từng thành viên: `.\scripts\run_member.ps1 03` (01 Vy · 02 Như · 03 Hân · 04 Châu · 05 Trân)
- Một file / một test: `pytest tests/03_Nguyen_Gia_Han_Leave/test_leave_apply_request.py -k LEV_APPLY_003`
- Debug có giao diện: thêm `--headed --slowmo 300`

## 7. Xem báo cáo
- `reports/report.html` (mở bằng trình duyệt), `reports/results.xml` (JUnit), `reports/run.log`.
- Screenshot/video: `screenshots/` (hoặc thư mục Evidence).
- Defect: `Group10_Defects.xlsx`; Test case: `Group10_OrangeHRM_TestCase_TongHop.xlsx`.

## 8. Quy ước
- Test gắn defect đã biết: `@pytest.mark.xfail(strict=True, reason="DEF_XXX_nnn: …")`.
- Mỗi test độc lập, tự tạo dữ liệu bằng `uniq()`; không phụ thuộc dữ liệu có sẵn trên demo.
- Quy trình Git: xem `docs/GIT_WORKFLOW.md`.

> Ghi chú: tên lệnh/tuỳ chọn pytest dựa trên cấu hình đã dùng trong các lần chạy (`reports/report.html`, `reports/results.xml`, pytest-playwright). Nếu repo của nhóm có `pytest.ini`/`conftest.py` khác, hãy chỉnh lại mục 6 cho khớp.
