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
  "id": "180",
  "slug": "sls-objection-handling-battlecard",
  "title": "Bộ thẻ xử lý từ chối giá, đối thủ và trì hoãn (Battlecard)",
  "description": "Xây dựng bộ tài liệu xử lý từ chối thực chiến (Objection Handling & Competitor Battlecards) giúp đội ngũ Sales phản hồi tự tin trước các rào cản về giá cao, so sánh đối thủ, chưa có ngân sách hoặc trì hoãn quyết định.",
  "category": "Bán hàng B2B/B2C, CRM & Chăm sóc Khách hàng",
  "language": "vi",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Nhật ký lý do từ chối & Deal thua",
      "detail": "Top 10 câu từ chối thường gặp nhất từ bản ghi âm cuộc gọi, lịch sử chat và dữ liệu Closed-Lost trên CRM."
    },
    {
      "field": "Thông tin đối thủ cạnh tranh chính",
      "detail": "3-5 đối thủ trực tiếp: bảng giá, tính năng nổi bật, điểm yếu thực tế, đánh giá từ khách hàng cũ."
    },
    {
      "field": "Điểm khác biệt độc tôn (USP)",
      "detail": "Những giá trị sản phẩm/dịch vụ của mình làm tốt hơn đối thủ kèm bằng chứng xác thực."
    },
    {
      "field": "Chính sách linh hoạt thương mại",
      "detail": "Các phương án thay thế giảm giá (chia kỳ thanh toán, gói khởi đầu nhỏ hơn, tặng kèm dịch vụ triển khai)."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Phân loại nhóm từ chối và đối thủ trọng tâm",
      "actions": [
        "Gom các lời từ chối thực tế vào 4 nhóm chính: Giá cả & Ngân sách, Thời điểm & Độ ưu tiên, Niềm tin & Rủi ro, Đối thủ cạnh tranh.",
        "Xác định 3-5 đối thủ xuất hiện nhiều nhất trong các thương vụ để lập Battlecard riêng cho từng đối thủ."
      ]
    },
    {
      "stepTitle": "Thiết kế kịch bản phản hồi theo quy trình 4 bước",
      "actions": [
        "Bước 1 (Đồng cảm): Công nhận góc nhìn của khách hàng không tranh cãi; Bước 2 (Cô lập): Đặt câu hỏi kiểm tra xem đây có phải rào cản duy nhất không.",
        "Bước 3 (Tái định khung): Chuyển trọng tâm từ 'Chi phí bỏ ra' sang 'Tổng chi phí sở hữu (TCO) hoặc giá trị thu về'; Bước 4 (Xác nhận): Hỏi lại mức độ giải tỏa của khách hàng."
      ]
    },
    {
      "stepTitle": "Xây dựng Thẻ chiến đấu đối thủ (Competitor Battlecard)",
      "actions": [
        "Liệt kê so sánh khách quan điểm mạnh/điểm yếu của đối thủ (tuyệt đối không bịa đặt hoặc nói xấu vi phạm Luật Cạnh tranh).",
        "Soạn các 'Câu hỏi gài bẫy tích cực' (Trap Questions) giúp khách hàng tự nhận ra tiêu chí quan trọng mà đối thủ còn thiếu."
      ]
    },
    {
      "stepTitle": "Xây dựng phương án xử lý từ chối trì hoãn và cắt giảm giá",
      "actions": [
        "Chuẩn bị bộ câu hỏi phân biệt 'Lý do thật' với 'Lý do thoái thác lịch sự' khi khách nói 'Để anh/chị suy nghĩ thêm'.",
        "Đưa ra quy tắc 'Give-Get': Nếu khách yêu cầu giảm giá hoặc ưu đãi thêm, Sales chỉ nhượng bộ khi nhận lại cam kết tương ứng (ký sớm trong tháng, thanh toán 100%, làm case study)."
      ]
    },
    {
      "stepTitle": "Đóng gói và diễn tập Role-play định kỳ",
      "actions": [
        "Lưu Battlecard ở định dạng dễ tra cứu nhanh trong 10 giây ngay trên CRM hoặc Notion khi đang gọi điện.",
        "Tổ chức buổi diễn tập Role-play 30 phút hàng tuần để đội Sales phản xạ tự nhiên với các tình huống khó."
      ]
    }
  ],
  "rules": [
    "Nguyên tắc Give-Get: Không bao giờ giảm giá đơn phương mà không có điều kiện đi kèm (Ví dụ: Giảm 5% nếu ký trước ngày 25 và thanh toán 100% một lần).",
    "Quy tắc Cô lập từ chối: Trước khi giải thích bất kỳ điều gì về giá, luôn hỏi 'Giả sử bài toán ngân sách được giải quyết phù hợp, giải pháp bên em đã đáp ứng 100% yêu cầu kỹ thuật của anh/chị chưa?'.",
    "Chuẩn mực cạnh tranh: Chỉ dùng thông tin công khai hoặc trải nghiệm được kiểm chứng khi nói về đối thủ; tập trung vào sự phù hợp của giải pháp với khách hàng."
  ],
  "pitfalls": [
    "Nghe khách chê đắt là lập tức xin giảm giá hoặc giải thích dài dòng một cách phòng thủ, khiến giá trị sản phẩm bị hạ thấp.",
    "Nói xấu trực tiếp đối thủ khiến khách hàng mất thiện cảm và nghi ngờ tính chuyên nghiệp của đội ngũ bán hàng.",
    "Xử lý nhầm 'lời từ chối giả' (khách nói bận hoặc đắt để từ chối khéo vì chưa thấy giá trị) bằng cách cố ép giảm giá."
  ],
  "checklist": [
    "Bộ kịch bản xử lý 10+ lời từ chối phổ biến theo mô hình 4 bước (Giá, Ngân sách, Trì hoãn, Thẩm quyền).",
    "3-5 Competitor Battlecards ngắn gọn 1 trang cho các đối thủ trực tiếp.",
    "Danh sách các phương án nhượng bộ thay thế cho giảm giá (Give-Get Playbook).",
    "Phiếu chấm điểm diễn tập Role-play xử lý từ chối cho đội Sales."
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
