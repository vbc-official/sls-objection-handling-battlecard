#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="180"
SKILL_SLUG="sls-objection-handling-battlecard"
REPO_URL="https://github.com/vbc-official/sls-objection-handling-battlecard.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Nhật ký lý do từ chối & Deal thua" "Top 10 câu từ chối thường gặp nhất từ bản ghi âm cuộc gọi, lịch sử chat và dữ liệu Closed-Lost trên CRM."
  printf '  - %s: %s\n' "Thông tin đối thủ cạnh tranh chính" "3-5 đối thủ trực tiếp: bảng giá, tính năng nổi bật, điểm yếu thực tế, đánh giá từ khách hàng cũ."
  printf '  - %s: %s\n' "Điểm khác biệt độc tôn (USP)" "Những giá trị sản phẩm/dịch vụ của mình làm tốt hơn đối thủ kèm bằng chứng xác thực."
  printf '  - %s: %s\n' "Chính sách linh hoạt thương mại" "Các phương án thay thế giảm giá (chia kỳ thanh toán, gói khởi đầu nhỏ hơn, tặng kèm dịch vụ triển khai)."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Bộ kịch bản xử lý 10+ lời từ chối phổ biến theo mô hình 4 bước (Giá, Ngân sách, Trì hoãn, Thẩm quyền)."
  printf '%s\n' "2. [ ] 3-5 Competitor Battlecards ngắn gọn 1 trang cho các đối thủ trực tiếp."
  printf '%s\n' "3. [ ] Danh sách các phương án nhượng bộ thay thế cho giảm giá (Give-Get Playbook)."
  printf '%s\n' "4. [ ] Phiếu chấm điểm diễn tập Role-play xử lý từ chối cho đội Sales."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
