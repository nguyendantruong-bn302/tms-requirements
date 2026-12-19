# TMS - Hệ thống Quản lý Đào tạo (ICTU)

> Repository mẫu phục vụ học phần **Phân tích và Quản lý Yêu cầu (AMS331)**.

## Thông tin dự án
- **Môn học:** Phân tích và Quản lý Yêu cầu (AMS331)
- **Thời gian dự kiến:** 12 tháng
- **Quy mô nhóm:** 12 người (3 BA, 5 Dev, 2 QA, 1 PO, 1 RE Lead)
- **Mô hình:** Hybrid (upfront planning kết hợp Agile/Scrum)

## Mục tiêu
Quản lý yêu cầu cho Hệ thống Quản lý Đào tạo (TMS), hỗ trợ đăng ký môn học trực tuyến, tra cứu thông tin đào tạo, theo dõi kết quả và cảnh báo học vụ.

## Phân cấp yêu cầu
- **NEED:** Nhu cầu nghiệp vụ, quản lý bằng Milestone/nhãn `NEED-xx`.
- **FEAT:** Tính năng/Epic, dùng Issue Template Feature Request và label `feature`.
- **UC:** Ca sử dụng/User Story, dùng template User Story và label `use-case`.
- **SUPL:** Yêu cầu phi chức năng, dùng label `non-functional` và nhóm FURPS+.

## Trạng thái Kanban
| Trạng thái | Ý nghĩa |
|---|---|
| Backlog | Đã ghi nhận, chưa phân tích |
| In Analysis | BA đang làm rõ yêu cầu |
| Specified | Đã có mô tả và acceptance criteria, sẵn sàng phát triển |
| In Development | Developer đang triển khai |
| In Review | Đang review/test |
| Done | Đã hoàn tất và xác minh |

## Traceability
1. Issue UC phải ghi rõ `FEAT ID` và liên kết issue FEAT cha bằng `#number`.
2. Issue FEAT chứa task list liên kết các UC con.
3. PR phải tham chiếu issue bằng `Closes #<number>` hoặc `Fixes #<number>`.
4. Ma trận tổng hợp nằm tại [docs/TRACEABILITY.md](docs/TRACEABILITY.md).

## Cấu trúc repository
```text
.github/
  ISSUE_TEMPLATE/
    feature-request.md
    user-story.md
    bug-report.md
    change-request.md
    config.yml
  workflows/
    auto-label-issues.yml
    auto-close-linked-issues.yml
    check-traceability.yml
docs/
  issue-seeds/
  TRACEABILITY.md
  THUC_HANH_VA_TRA_LOI.md
scripts/
  bootstrap-github.ps1
labels.csv
README.md
```

## Khởi tạo trên GitHub
1. Tạo repository tên `tms-requirements` trên GitHub.
2. Giải nén bộ mã nguồn này, mở thư mục `tms-requirements` bằng Visual Studio Code.
3. Mở Terminal trong VS Code và chạy:
   ```powershell
   gh auth login
   gh repo set-default OWNER/tms-requirements
   .\scripts\bootstrap-github.ps1
   ```
   Thay `OWNER` bằng tên tài khoản GitHub. Script tạo labels, milestones và 8 issue mẫu. Cần cài GitHub CLI (`gh`) và đăng nhập trước.
4. Tạo GitHub Project dạng Board tên `TMS — Requirement Tracker`; thêm các trường trạng thái như phần Kanban ở trên. Cấu hình workflow tự động trong tab Workflows theo hướng dẫn ở `docs/THUC_HANH_VA_TRA_LOI.md`.
5. Đẩy repository:
   ```powershell
   git init
   git add .
   git commit -m "Initial TMS requirements management setup"
   git branch -M main
   git remote add origin https://github.com/OWNER/tms-requirements.git
   git push -u origin main
   ```

## Lưu ý
- GitHub Issue Templates và Actions được cấu hình bằng các file trong `.github`.
- Labels, Milestones và Project Board là dữ liệu/thiết lập trên GitHub, không tự xuất hiện chỉ vì có file trong repository. Dùng script bootstrap cho labels, milestones và issue mẫu; tạo Project Board và workflow theo hướng dẫn.
- GitHub Actions cần bật trong Settings → Actions nếu repository đang tắt Actions.
