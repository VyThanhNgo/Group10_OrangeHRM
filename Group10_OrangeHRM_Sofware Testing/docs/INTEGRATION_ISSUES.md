# Lỗi tích hợp & cách xử lý (Assignment 8 – Issues & Solutions)
Nguồn: log chạy 441 test (Run C). Nguyên nhân là suy luận từ traceback, cần xác nhận khi chạy lại.

| # | Hiện tượng | Nguyên nhân nghi ngờ | Xử lý |
|---|---|---|---|
| 1 | `create_candidate() got an unexpected keyword argument 'with_vacancy'` (REC_CANDIDATE_005) | Chữ ký helper dùng chung lệch giữa test và helper sau khi gộp | 1 module helper chung, thống nhất chữ ký, thêm test import smoke |
| 2 | 27 test REC_STATUS timeout ở nút Shortlist | Ứng viên tạo không gắn Vacancy (Vacancy = N/A) nên không hiện nút | Fixture tạo vacancy + ứng viên có vacancy |
| 3 | 25 ERROR Admin CATALOG: `Page.goto` timeout 15s | Fixture/trang Job quá chậm | goto 45–60s, `wait_until="domcontentloaded"`, retry |
| 4 | 29 ERROR Time SearchTimesheet: `wait_for` 20s | Fixture dùng chung hỏng hoặc thiếu timesheet/tài khoản | Sửa fixture, dựng dữ liệu đầu phiên |
| 5 | Không đăng nhập `sup_test`, `ess2_test` | Tài khoản mất sau khi demo reset | Tạo tài khoản qua Admin ở setup |
| 6 | Leave APPLY_003–030 timeout liên tiếp | Thiếu ESS/entitlement hoặc trang không tải | Fixture ESS + entitlement |
| 7 | Test gắn defect báo Fail (APPROVE_007, SEARCH_016, SEARCH_020, CANDIDATE_026) | Chưa đánh dấu xfail | `xfail(strict=True, reason="DEF_…")` |
| 8 | Run chậm 3:21:37 so với 1:06:27 | Demo dùng chung quá tải | Chạy ngoài giờ cao điểm, `--reruns`, tăng timeout hợp lý |
| 9 | Tên thư mục `Tram` vs `Tran` | Đổi tên không đồng bộ | `git mv` + sửa tham chiếu |
