# Traceability Matrix — TMS

> Cập nhật số issue GitHub thực tế sau khi chạy script bootstrap. Các mã NEED/FEAT/UC là mã nghiệp vụ; số `#` là số issue GitHub.

| Requirement ID | NEED | FEAT | UC | SUPL | Trạng thái mẫu | Phase |
|---|---|---|---|---|---|---|
| NEED-01 | NEED-01 | FEAT-01 | UC-DK-01, UC-DK-02 | SUPL-P-01 | In Analysis | Phase 1 |
| NEED-01 | NEED-01 | FEAT-02 | UC-TKB-01 | SUPL-P-01 | Backlog | Phase 1 |
| NEED-02 | NEED-02 | FEAT-03 | UC-CTDT-01 | SUPL-U-01 | Backlog | Phase 2 |

## Quy tắc cập nhật
- Khi tạo UC, điền mã FEAT cha và số issue FEAT cha vào phần `FEAT issue`.
- Trong issue FEAT cha, thêm task list chứa các issue UC con, ví dụ `- [ ] #12`.
- Khi tạo PR, ghi `Closes #12` trong mô tả nếu PR hoàn thành UC #12.
- Cập nhật trạng thái và Sprint/Phase khi issue thay đổi.
