#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="319"
SKILL_SLUG="fnb-google-maps-tripadvisor-rep"
REPO_URL="https://github.com/vbc-official/fnb-google-maps-tripadvisor-rep.git"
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
  printf '  - %s: %s\n' "Thông tin hồ sơ Google/TripAdvisor" "Điểm số hiện tại, tổng số lượt đánh giá và các nền tảng trọng yếu (Google Maps, TripAdvisor, Booking, Agoda, Foody)."
  printf '  - %s: %s\n' "Nội dung các review tiêu cực cần xử lý" "Nguyên văn các bình luận 1-3 sao gần nhất kèm bối cảnh thực tế đã xảy ra tại quán/khách sạn."
  printf '  - %s: %s\n' "Chính sách bù đắp dịch vụ (Recovery)" "Mức ngân sách hoặc quyền hạn của quản lý để mời lại khách trải nghiệm, hoàn tiền hoặc tặng voucher xin lỗi."
  printf '  - %s: %s\n' "Điểm chạm thu thập đánh giá" "Các vị trí có thể đặt mã QR xin đánh giá (hóa đơn, bàn ăn, quầy lễ tân, tin nhắn Zalo sau check-out)."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Bộ 10 mẫu kịch bản phản hồi review tiêu cực theo từng tình huống (món dở, đợi lâu, thái độ nhân viên, giá cao, review nhầm/ảo)."
  printf '%s\n' "2. [ ] Bộ mẫu phản hồi review 4-5 sao tối ưu từ khóa Local SEO cho Google Maps và TripAdvisor."
  printf '%s\n' "3. [ ] Quy trình xử lý khi gặp bão đánh giá 1 sao (Review Bombing) và hướng dẫn báo cáo vi phạm lên Google."
  printf '%s\n' "4. [ ] Thiết kế quy trình 3 bước xin đánh giá tự nhiên tại điểm chạm quầy lễ tân / thanh toán."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Kiểm toán hồ sơ và phân loại nhóm nguyên nhân đánh giá tiêu cực"
  printf '   - %s\n' "Tổng hợp toàn bộ review 1-3 sao trong 90 ngày gần nhất, phân loại theo 4 nhóm: Chất lượng món/phòng, Tốc độ phục vụ, Thái độ nhân sự, Giá cả/Minh bạch."
  printf '   - %s\n' "Xác định xem có đánh giá nào vi phạm chính sách nền tảng (review nhầm quán, spam từ tài khoản đối thủ, lời lẽ xúc phạm cá nhân) để tiến hành gắn cờ báo cáo (Flag) gỡ bỏ."
  printf '%s\n' "2. Phản hồi 100% đánh giá tiêu cực trong vòng 24 giờ theo cấu trúc chuẩn"
  printf '   - %s\n' "Áp dụng cấu trúc 4 bước cho mọi review xấu: 1. Cảm ơn khách đã phản hồi -> 2. Xin lỗi chân thành về trải nghiệm chưa trọn vẹn (không đổ lỗi cho khách hay nhân viên) -> 3. Nêu ngắn gọn hành động đã/đang khắc phục -> 4. Mời khách liên hệ trực tiếp (SĐT/Email quản lý) để được hỗ trợ riêng."
  printf '   - %s\n' "Tuyệt đối không dùng một mẫu trả lời rập khuôn (Copy-Paste) cho tất cả mọi người, và không tranh cãi tay đôi công khai để giữ thiện cảm với hàng nghìn khách mới sẽ đọc bình luận đó."
  printf '%s\n' "3. Phản hồi đánh giá 4-5 sao để tối ưu SEO địa phương (Local SEO)"
  printf '   - %s\n' "Trả lời các đánh giá tích cực trong vòng 48 giờ, nhắc lại khéo léo tên món ăn hoặc dịch vụ nổi bật mà khách đã khen để tăng từ khóa tìm kiếm tự nhiên trên Google Maps."
  printf '   - %s\n' "Chia sẻ các đánh giá 5 sao xuất sắc lên bảng tin nội bộ để khen thưởng nhân viên được nhắc tên."
  printf '%s\n' "4. Xây dựng phễu thu thập đánh giá tích cực tự nhiên từ khách hài lòng"
  printf '   - %s\n' "Đào tạo nhân viên phục vụ/lễ tân chỉ mời khách quét QR đánh giá sau khi đã kiểm tra chắc chắn khách hài lòng với bữa ăn/kỳ nghỉ (không hỏi xin đánh giá khi khách đang vội hoặc vừa gặp sự cố)."
  printf '   - %s\n' "Đơn giản hóa thao tác: tạo link rút gọn hoặc mã QR dẫn thẳng vào khung viết đánh giá Google Maps, không yêu cầu khách điền khảo sát dài dòng trước đó."
  printf '%s\n' "5. Đóng vòng lặp cải tiến vận hành (Close the Loop)"
  printf '   - %s\n' "Đưa các lỗi lặp lại từ review vào cuộc họp giao ban tuần với Bếp trưởng/Giám sát buồng để sửa triệt để tận gốc."
  printf '   - %s\n' "Theo dõi chỉ số điểm trung bình và tỷ lệ % đánh giá mới mỗi tháng."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "Thời gian phản hồi vàng (SLA): <= 24 giờ đối với đánh giá 1-2 sao; <= 48 giờ đối với đánh giá 3-5 sao."
  printf '  * %s\n' "Quy tắc 'Độc giả thứ ba': Khi trả lời một review 1 sao vô lý, mục tiêu không phải để thắng người viết review đó, mà là để thuyết phục 1.000 khách hàng tiềm năng khác đang đọc bình luận thấy được sự chuyên nghiệp và cầu thị của quán."
  printf '  * %s\n' "Tác động của điểm số: Nâng điểm trung bình trên OTA/Google từ 4.0 lên 4.5 thường giúp tăng tỷ lệ nhấp và đặt chỗ tự nhiên từ 15% đến 25%."
    ;;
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
