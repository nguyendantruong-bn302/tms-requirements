# Hướng dẫn thực hành và trả lời câu hỏi — TMS

## 1. Milestones đề xuất
| Milestone | Thời gian | Nội dung |
|---|---|---|
| Phase 1 — MVP | Tháng 1–4 | NEED-01, FEAT-01, FEAT-02; đăng nhập, đăng ký môn, thời khóa biểu |
| Phase 2 — Enhanced | Tháng 5–8 | NEED-02, FEAT-03; tra cứu chương trình, lịch sử và dashboard |
| Phase 3 — Advanced | Tháng 9–12 | NEED-03, cảnh báo học vụ và báo cáo phân tích |

## 2. Tạo Project Board
Trong repository chọn Projects → New project → Board. Đặt tên `TMS — Requirement Tracker`. Tạo trường Status với các lựa chọn:
`Backlog`, `In Analysis`, `Specified`, `In Development`, `In Review`, `Done`.
Thêm các issue vào board. GitHub Projects mới dùng trường Status thay vì các cột kiểu cũ.

## 3. Automation
Trong Project → Workflows:
- Auto-add to project: bật để tự thêm issue phù hợp (lọc theo label `use-case` nếu giao diện hỗ trợ filter).
- Item closed: đặt Status = Done.
- Item reopened: đặt Status = In Analysis.
- PR merged: cân nhắc đặt Status = In Review hoặc Done theo quy trình QA thực tế. Không nên tự chuyển sang Done nếu chưa kiểm thử.

## 4. Tạo 8 issue mẫu
Chạy `scripts/bootstrap-github.ps1` sau khi đã đăng nhập GitHub CLI. Script tạo 5 labels nhóm loại/trạng thái, 4 nhóm ưu tiên/FURPS, 3 NEED labels, 3 milestones và 8 issue mẫu. Nội dung mẫu đầy đủ nằm trong `docs/issue-seeds/`.
Sau khi tạo issue, mở từng UC và bổ sung số issue FEAT cha vào dòng `FEAT issue: #N`; trong FEAT thêm task list `- [ ] #N` tương ứng.

## 5. Trả lời câu hỏi tự kiểm tra

### Câu 1
Số issue trong mỗi cột được xác định trực tiếp trên Project Board sau khi thêm issue và cập nhật Status; không thể điền một con số cố định khi chưa chạy repository thực tế. Issue bị blocked là issue có label `blocked` và cần ghi rõ dependency đang chặn. Issue sẵn sàng cho developer có label `ready-for-dev`, đã có mô tả rõ ràng, acceptance criteria kiểm thử được, dependency đã xử lý và đang ở trạng thái `Specified`.

### Câu 2
Issue Template chuẩn hóa đầu vào: buộc người tạo cung cấp user story, acceptance criteria, dependency và thông tin cần thiết; giảm thiếu sót và cách viết không đồng nhất. GitHub Actions tự động kiểm tra hoặc thực hiện quy tắc sau khi issue/PR được tạo, ví dụ gán label, kiểm tra traceability, đóng issue khi PR merge. Có thể dùng riêng từng công cụ nhưng hiệu quả tốt nhất là kết hợp: template hướng dẫn con người nhập đúng, Actions kiểm tra/tự động hóa. Actions không thay thế việc phân tích nghiệp vụ.

### Câu 3
Khi UC thiếu liên kết FEAT hoặc label, template đã đặt sẵn label `use-case` và trường FEAT ID/FEAT issue để nhắc người tạo. Workflow `check-traceability.yml` chạy mỗi thứ Hai và có thể chạy thủ công, liệt kê UC thiếu tham chiếu FEAT trong log Actions. Built-in Automation có thể tự thêm issue có label `use-case` vào Project, nhưng không tự phát hiện nội dung thiếu liên kết. BA/RE Lead cần kiểm tra log và bổ sung liên kết; có thể nâng cấp workflow để tạo comment hoặc mở cảnh báo tự động.

### Câu 4
Workflow hoàn chỉnh nằm tại `.github/workflows/auto-label-issues.yml`. Khi issue được mở, workflow đọc labels hiện có; nếu có `bug` thì bỏ qua, ngược lại thêm `needs-analysis` nếu chưa có. Workflow khai báo quyền `issues: write` tối thiểu cần thiết và dùng `actions/github-script@v7`.

### Câu 5
Với 12 người và 80 UC, GitHub Issues/Projects có thể đáp ứng ở quy mô nhóm nhỏ-vừa, nhất là khi quy trình đơn giản và nhóm quen GitHub. Hạn chế rõ dần gồm: báo cáo truy vấn và dashboard chuyên sâu hạn chế; quản lý requirement baseline/version và impact analysis chưa mạnh; liên kết traceability nhiều cấp chủ yếu dựa trên nội dung/issue number; workflow phức tạp cần tự viết Actions; phân quyền và quy trình phê duyệt yêu cầu không chuyên sâu như công cụ RM chuyên dụng. Giải pháp: thống nhất mã định danh và template; duy trì Traceability Matrix; dùng labels/milestones/Projects; bổ sung Actions/API cho kiểm tra; khi dự án lớn hơn cân nhắc Jira hoặc công cụ RM chuyên dụng và tích hợp hai hệ thống.

## 6. Lưu ý kỹ thuật
- `auto-label-issues.yml` xử lý yêu cầu tự động gán `needs-analysis`, ngoại trừ issue có label `bug`.
- `auto-close-linked-issues.yml` đóng issue có từ khóa `Closes #N`/`Fixes #N` khi PR merge. GitHub cũng hỗ trợ cơ chế liên kết issue chuẩn này.
- `check-traceability.yml` là bước kiểm tra cơ bản theo mẫu văn bản; cần người quản lý rà soát kết quả, vì biểu thức tìm kiếm không thay thế kiểm tra ngữ nghĩa.
