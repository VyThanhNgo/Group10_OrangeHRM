# Quy trình GitHub – Nhóm 10
Yêu cầu đề: mỗi thành viên có **branch riêng**, tự commit/push, **≥1 Pull Request**, thực hành Clone–Branch–Commit–Push–PR–Merge. Lead điều phối, **không làm thay**.

## Mỗi thành viên
```bash
git clone <REPO_URL> && cd <REPO>
git checkout dev && git pull
git checkout -b feature/<mssv>-<ten>      # ví dụ feature/23130393-vy
# làm việc trong thư mục tests/0X_… của mình
git add tests/01_Ngo_Thanh_Vy_Admin
git commit -m "feat(admin): add F13 create user tests"
git push -u origin feature/23130393-vy
```
Mở Pull Request: base `dev` ← compare nhánh của mình; mô tả: chức năng, số test, kết quả chạy, ảnh minh chứng. Chụp màn hình commit/PR đặt tên `MaSV_HoTen.png` (Assignment 6).

## Lead
1. Review PR (chạy `scripts/run_member.ps1 <id>` trước khi merge), yêu cầu sửa nếu xung đột file dùng chung.
2. Merge vào `dev`; khi ổn định: PR `dev` → `main`.
3. Đổi tên thư mục Recruitment: `git mv tests/05_Huynh_Thi_Ngoc_Tram_Recruitment tests/05_Huynh_Thi_Ngoc_Tran_Recruitment` rồi sửa mọi đường dẫn nhắc tới "Tram" (README, tài liệu test case, test mapping).
4. Tag bản nộp: `git tag v1.0-final && git push --tags`.

## Quy ước commit
`feat|fix|docs|test(<module>): <nội dung>` – mỗi commit một việc, commit đều đặn để lịch sử thể hiện đóng góp.

## Quy tắc file dùng chung (tránh lỗi tích hợp)
Chỉ sửa helper/`conftest.py` dùng chung qua PR riêng có lead duyệt; không đổi chữ ký hàm đang được thành viên khác dùng.
