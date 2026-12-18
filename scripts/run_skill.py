#!/usr/bin/env python3
"""Python runner and input validator for fnb-google-maps-tripadvisor-rep."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "319",
  "slug": "fnb-google-maps-tripadvisor-rep",
  "title": "Quản trị đánh giá Google Maps, TripAdvisor và phản hồi review tiêu cực",
  "description": "Thiết lập hệ thống quản trị danh tiếng trực tuyến (ORM - Online Reputation Management) cho nhà hàng và khách sạn trên Google Maps, TripAdvisor và OTA: tăng lượng đánh giá 5 sao tự nhiên, phản hồi chuyên nghiệp mọi review 1-3 sao và xử lý các đánh giá ảo/chơi xấu.",
  "category": "F&B, Nhà hàng, Khách sạn & Du lịch",
  "language": "vi",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Thông tin hồ sơ Google/TripAdvisor",
      "detail": "Điểm số hiện tại, tổng số lượt đánh giá và các nền tảng trọng yếu (Google Maps, TripAdvisor, Booking, Agoda, Foody)."
    },
    {
      "field": "Nội dung các review tiêu cực cần xử lý",
      "detail": "Nguyên văn các bình luận 1-3 sao gần nhất kèm bối cảnh thực tế đã xảy ra tại quán/khách sạn."
    },
    {
      "field": "Chính sách bù đắp dịch vụ (Recovery)",
      "detail": "Mức ngân sách hoặc quyền hạn của quản lý để mời lại khách trải nghiệm, hoàn tiền hoặc tặng voucher xin lỗi."
    },
    {
      "field": "Điểm chạm thu thập đánh giá",
      "detail": "Các vị trí có thể đặt mã QR xin đánh giá (hóa đơn, bàn ăn, quầy lễ tân, tin nhắn Zalo sau check-out)."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Kiểm toán hồ sơ và phân loại nhóm nguyên nhân đánh giá tiêu cực",
      "actions": [
        "Tổng hợp toàn bộ review 1-3 sao trong 90 ngày gần nhất, phân loại theo 4 nhóm: Chất lượng món/phòng, Tốc độ phục vụ, Thái độ nhân sự, Giá cả/Minh bạch.",
        "Xác định xem có đánh giá nào vi phạm chính sách nền tảng (review nhầm quán, spam từ tài khoản đối thủ, lời lẽ xúc phạm cá nhân) để tiến hành gắn cờ báo cáo (Flag) gỡ bỏ."
      ]
    },
    {
      "stepTitle": "Phản hồi 100% đánh giá tiêu cực trong vòng 24 giờ theo cấu trúc chuẩn",
      "actions": [
        "Áp dụng cấu trúc 4 bước cho mọi review xấu: 1. Cảm ơn khách đã phản hồi -> 2. Xin lỗi chân thành về trải nghiệm chưa trọn vẹn (không đổ lỗi cho khách hay nhân viên) -> 3. Nêu ngắn gọn hành động đã/đang khắc phục -> 4. Mời khách liên hệ trực tiếp (SĐT/Email quản lý) để được hỗ trợ riêng.",
        "Tuyệt đối không dùng một mẫu trả lời rập khuôn (Copy-Paste) cho tất cả mọi người, và không tranh cãi tay đôi công khai để giữ thiện cảm với hàng nghìn khách mới sẽ đọc bình luận đó."
      ]
    },
    {
      "stepTitle": "Phản hồi đánh giá 4-5 sao để tối ưu SEO địa phương (Local SEO)",
      "actions": [
        "Trả lời các đánh giá tích cực trong vòng 48 giờ, nhắc lại khéo léo tên món ăn hoặc dịch vụ nổi bật mà khách đã khen để tăng từ khóa tìm kiếm tự nhiên trên Google Maps.",
        "Chia sẻ các đánh giá 5 sao xuất sắc lên bảng tin nội bộ để khen thưởng nhân viên được nhắc tên."
      ]
    },
    {
      "stepTitle": "Xây dựng phễu thu thập đánh giá tích cực tự nhiên từ khách hài lòng",
      "actions": [
        "Đào tạo nhân viên phục vụ/lễ tân chỉ mời khách quét QR đánh giá sau khi đã kiểm tra chắc chắn khách hài lòng với bữa ăn/kỳ nghỉ (không hỏi xin đánh giá khi khách đang vội hoặc vừa gặp sự cố).",
        "Đơn giản hóa thao tác: tạo link rút gọn hoặc mã QR dẫn thẳng vào khung viết đánh giá Google Maps, không yêu cầu khách điền khảo sát dài dòng trước đó."
      ]
    },
    {
      "stepTitle": "Đóng vòng lặp cải tiến vận hành (Close the Loop)",
      "actions": [
        "Đưa các lỗi lặp lại từ review vào cuộc họp giao ban tuần với Bếp trưởng/Giám sát buồng để sửa triệt để tận gốc.",
        "Theo dõi chỉ số điểm trung bình và tỷ lệ % đánh giá mới mỗi tháng."
      ]
    }
  ],
  "rules": [
    "Thời gian phản hồi vàng (SLA): <= 24 giờ đối với đánh giá 1-2 sao; <= 48 giờ đối với đánh giá 3-5 sao.",
    "Quy tắc 'Độc giả thứ ba': Khi trả lời một review 1 sao vô lý, mục tiêu không phải để thắng người viết review đó, mà là để thuyết phục 1.000 khách hàng tiềm năng khác đang đọc bình luận thấy được sự chuyên nghiệp và cầu thị của quán.",
    "Tác động của điểm số: Nâng điểm trung bình trên OTA/Google từ 4.0 lên 4.5 thường giúp tăng tỷ lệ nhấp và đặt chỗ tự nhiên từ 15% đến 25%."
  ],
  "pitfalls": [
    "Cãi nhau tay đôi, miệt thị hoặc tiết lộ thông tin cá nhân/camera của khách hàng dưới phần bình luận, khiến cộng đồng mạng phẫn nộ và kéo vào đánh giá 1 sao hàng loạt (Review Bombing).",
    "Mua dịch vụ buff đánh giá ảo hàng loạt trong thời gian ngắn khiến thuật toán Google phát hiện spam, khóa hoặc xóa sạch đánh giá của quán.",
    "Chỉ chăm chăm trả lời review 1 sao mà bỏ mặc không cảm ơn các khách hàng đã dành thời gian viết review 5 sao chi tiết."
  ],
  "checklist": [
    "Bộ 10 mẫu kịch bản phản hồi review tiêu cực theo từng tình huống (món dở, đợi lâu, thái độ nhân viên, giá cao, review nhầm/ảo).",
    "Bộ mẫu phản hồi review 4-5 sao tối ưu từ khóa Local SEO cho Google Maps và TripAdvisor.",
    "Quy trình xử lý khi gặp bão đánh giá 1 sao (Review Bombing) và hướng dẫn báo cáo vi phạm lên Google.",
    "Thiết kế quy trình 3 bước xin đánh giá tự nhiên tại điểm chạm quầy lễ tân / thanh toán."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
