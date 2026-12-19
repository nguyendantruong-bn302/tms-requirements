$ErrorActionPreference = "Stop"

# Run after: gh auth login
$repo = gh repo view --json nameWithOwner --jq .nameWithOwner
if (-not $repo) { throw "Chua chon repository mac dinh. Hay chay: gh repo set-default OWNER/tms-requirements" }

$labels = @(
  @("feature","0E8A16","FEAT - Tinh nang"),
  @("use-case","1D76DB","UC - Ca su dung"),
  @("non-functional","F9D0C4","SUPL - Phi chuc nang"),
  @("bug","D73A4A","Bao cao loi"),
  @("change-request","B60205","Yeu cau thay doi"),
  @("NEED-01","0B2E59","Tu dong hoa dang ky mon"),
  @("NEED-02","0B2E59","Minh bach thong tin dao tao"),
  @("NEED-03","0B2E59","Canh bao hoc vu som"),
  @("P0-Critical","B60205","Must-have blocker"),
  @("P1-High","D93F0B","Must-have"),
  @("P2-Medium","FBCA04","Should-have"),
  @("P3-Low","0E8A16","Could-have"),
  @("needs-analysis","5319E7","Can BA phan tich"),
  @("ready-for-dev","006B75","San sang phat trien"),
  @("in-progress","FBCA04","Dang thuc hien"),
  @("blocked","D73A4A","Bi chan dependency"),
  @("FURPS-F","BFDADC","Functionality"),
  @("FURPS-U","BFDADC","Usability"),
  @("FURPS-R","BFDADC","Reliability"),
  @("FURPS-P","BFDADC","Performance"),
  @("FURPS-S","BFDADC","Supportability")
)
foreach ($l in $labels) {
  gh label create $l[0] --color $l[1] --description $l[2] --repo $repo 2>$null
  if ($LASTEXITCODE -ne 0) { gh label edit $l[0] --color $l[1] --description $l[2] --repo $repo | Out-Null }
}

$milestones = @(
  @("Phase 1 - MVP","NEED-01, FEAT-01, FEAT-02; thang 1-4"),
  @("Phase 2 - Enhanced","NEED-02, FEAT-03; thang 5-8"),
  @("Phase 3 - Advanced","NEED-03; thang 9-12")
)
foreach ($m in $milestones) {
  gh api repos/$repo/milestones -f title="$($m[0])" -f description="$($m[1])" 2>$null | Out-Null
}

$issueDefs = @(
  @{title="[NEED] NEED-01 - Tu dong hoa dang ky mon hoc"; body="Nhu cau: Tu dong hoa dang ky mon hoc, giam thao tac thu cong va thoi gian xu ly.`nPhase: 1 - MVP."; labels="NEED-01,P0-Critical"},
  @{title="[NEED] NEED-02 - Minh bach thong tin dao tao"; body="Nhu cau: Sinh vien tra cuu tap trung chuong trinh, lich hoc va tien do hoc tap.`nPhase: 2 - Enhanced."; labels="NEED-02,P1-High"},
  @{title="[FEAT] FEAT-01 - Dang ky mon hoc truc tuyen"; body="NEED ID: NEED-01`nCho phep sinh vien chon lop hoc phan va dang ky; kiem tra tien quyet, si so, trung lich.`nAcceptance Criteria:`n- [ ] Kiem tra dieu kien tien quyet`n- [ ] Kiem tra si so`n- [ ] Kiem tra trung lich`n- [ ] Gui xac nhan"; labels="feature,NEED-01,needs-analysis"},
  @{title="[FEAT] FEAT-02 - Xep thoi khoa bieu"; body="NEED ID: NEED-01`nHien thi thoi khoa bieu theo tuan va canh bao trung lich.`nAcceptance Criteria:`n- [ ] Hien thi lich theo tuan`n- [ ] Canh bao trung tiet"; labels="feature,NEED-01,needs-analysis"},
  @{title="[FEAT] FEAT-03 - Tra cuu chuong trinh dao tao"; body="NEED ID: NEED-02`nSinh vien tra cuu hoc phan va tin chi tich luy.`nAcceptance Criteria:`n- [ ] Hien thi hoc phan`n- [ ] Hien thi tin chi"; labels="feature,NEED-02,needs-analysis"},
  @{title="[UC] UC-DK-01 - Dang ky mon hoc"; body="User Story: La sinh vien, toi muon dang ky lop hoc phan truc tuyen de hoan thanh dang ky hoc ky.`nFEAT ID: FEAT-01`nFEAT issue: bo sung #so-issue-FEAT-01 sau khi tao.`nAcceptance Criteria:`n- [ ] Kiem tra tien quyet`n- [ ] Kiem tra si so va trung lich"; labels="use-case,needs-analysis,P1-High"},
  @{title="[UC] UC-DK-02 - Huy dang ky mon hoc"; body="User Story: La sinh vien, toi muon huy lop da dang ky trong thoi han cho phep.`nFEAT ID: FEAT-01`nFEAT issue: bo sung #so-issue-FEAT-01 sau khi tao.`nAcceptance Criteria:`n- [ ] Huy trong thoi han`n- [ ] Cap nhat si so"; labels="use-case,needs-analysis,P2-Medium"},
  @{title="[UC] UC-TKB-01 - Xem thoi khoa bieu"; body="User Story: La sinh vien, toi muon xem thoi khoa bieu theo tuan.`nFEAT ID: FEAT-02`nFEAT issue: bo sung #so-issue-FEAT-02 sau khi tao.`nAcceptance Criteria:`n- [ ] Hien thi lich theo ngay/tiet`n- [ ] Chuyen tuan"; labels="use-case,needs-analysis,P2-Medium"}
)

foreach ($i in $issueDefs) {
  $labelArgs = $i.labels.Split(",")
  gh issue create --repo $repo --title $i.title --body $i.body --label $labelArgs | Out-Null
}
Write-Host "Da tao labels, milestones va issue mau. Kiem tra Issues; sau do tao Project Board theo docs/THUC_HANH_VA_TRA_LOI.md." -ForegroundColor Green
