import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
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
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
