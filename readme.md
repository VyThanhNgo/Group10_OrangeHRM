
# Group 10 – OrangeHRM Automation Testing Project

## 1. Project Overview
Đồ án cuối kỳ môn Software Testing (Assignment 10). Nhóm kiểm thử website OrangeHRM bằng cách phân tích chức năng, thiết kế Test Case, viết Automation Script, chạy Full Test Suite, ghi nhận Defect và tổng hợp báo cáo.

- Phạm vi: 5 module, 15 chức năng (F01–F15).
- Kết quả Automation (Full Test Suite): 513 TC – **189 Passed, 27 Failed, 294 Skipped, 3 XFailed**, thời gian chạy 01:06:27.
- Kiểm thử thủ công: 441 TC – 349 Pass, 31 Fail, 60 Untested, 1 Skipped. *(Hai bộ số liệu được đo độc lập, không cộng gộp.)*

## 2. Website được kiểm thử
OrangeHRM 5.x Demo: https://opensource-demo.orangehrmlive.com
(Tài khoản Admin công khai của bản demo: `Admin` / `admin123`)

## 3. Danh sách thành viên
| Thành viên | MSSV | Module | Chức năng | GitHub |
|---|---|---|---|---|
| Ngô Thanh Vy (Nhóm trưởng) | 23130393 | Admin | F13–F15 | VyThanhNgo |
| Phan Thị Huỳnh Như | 23130224 | PIM | F01–F03 | 23130224-PhanThiHuynhNhu |
| Nguyễn Gia Hân | 23130089 | Leave | F04–F06 | Nguyen-Gia-Han89 |
| Nguyễn Thị Hồng Châu | 23130029 | Time | F07–F09 | HngChau |
| Huỳnh Thị Ngọc Trân | 23130342 | Recruitment | F10–F12 | Tran-CT |

## 4. Công nghệ và công cụ
- Python, Pytest, Playwright (pytest-playwright), pytest-html
- Trình duyệt: Chromium
- Quản lý mã nguồn: Git/GitHub (mỗi thành viên một nhánh riêng, Pull Request, merge vào `dev` rồi `main`)
- Tài liệu: Google Sheets, Google Slides, Google Drive

## 5. Cấu trúc thư mục
> Cập nhật phần này cho khớp với thư mục thực tế của repo.
```
.
├── group10.txt                 # Link tài liệu và danh sách thành viên
├── README.md
├── .gitignore
├── requirements.txt
├── pytest.ini
├── tests/
│   ├── 01_Ngo_Thanh_Vy_Admin/
│   ├── 02_Phan_Thi_Huynh_Nhu_PIM/
│   ├── 03_Nguyen_Gia_Han_Leave/
│   ├── 04_Nguyen_Thi_Hong_Chau_Time/
│   └── 05_Huynh_Thi_Ngoc_Tran_Recruitment/
├── test-data/
├── reports/                    # report.html, results.xml
└── screenshots/                # ảnh chụp, video, evidence
```

## 6. Cài đặt và cấu hình
Yêu cầu: Python 3.10 trở lên, Git.
```
git clone https://github.com/VyThanhNgo/Group10_OrangeHRM.git
cd Group10_OrangeHRM
python -m venv .venv
.venv\Scripts\activate
pip install -r requirements.txt
playwright install chromium
```
Nếu chưa có `requirements.txt`: `pip install pytest pytest-playwright pytest-html`

## 7. Chạy Test Script của từng thành viên
```
python -m pytest tests/01_Ngo_Thanh_Vy_Admin -v --html=reports/report_admin.html --self-contained-html
python -m pytest tests/02_Phan_Thi_Huynh_Nhu_PIM -v --html=reports/report_pim.html --self-contained-html
python -m pytest tests/03_Nguyen_Gia_Han_Leave -v --html=reports/report_leave.html --self-contained-html
python -m pytest tests/04_Nguyen_Thi_Hong_Chau_Time -v --html=reports/report_time.html --self-contained-html
python -m pytest tests/05_Huynh_Thi_Ngoc_Tran_Recruitment -v --html=reports/report_recruitment.html --self-contained-html
```
Chạy một test cụ thể, mở trình duyệt để quan sát: thêm `-k "<tên test>" --headed`.

## 8. Chạy toàn bộ Test Suite
```
python -m pytest tests -v --html=reports/report.html --self-contained-html --junitxml=reports/results.xml
```
Thời gian chạy khoảng 1 giờ. Không dừng giữa chừng (Ctrl+C) vì báo cáo chỉ được tạo khi chạy xong.

## 9. Xem Test Report và Screenshots
- Báo cáo HTML: `reports/report.html` (mở bằng trình duyệt).
- Báo cáo XML: `reports/results.xml`.
- Ảnh chụp, video: thư mục `screenshots/`.
- Trên Google Drive: https://drive.google.com/drive/folders/11dM_c2YH-HVKXUgnnFT0UKyFbsEiche8
## 10. Ghi chú về kết quả
- Test Case **Skipped** (294) là các TC chưa tự động hóa hoặc thiếu điều kiện tiền đề (tài khoản ESS/Supervisor, Leave Entitlement). Skipped không được tính là Pass.
- Test Case **Fail** (27) không đồng nghĩa với 27 defect của website. Phân tích nguyên nhân nằm ở sheet "Phân tích Fail" trong file Test Case.
- Defect đã xác minh được ghi trong file `Group10_Defects` (Google Sheets).
