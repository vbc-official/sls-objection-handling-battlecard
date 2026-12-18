<#
.SYNOPSIS
PowerShell runner for standalone skill repository sls-objection-handling-battlecard.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/sls-objection-handling-battlecard'
)

$ErrorActionPreference = 'Stop'
$SkillId = '180'
$SkillSlug = 'sls-objection-handling-battlecard'
$RepoUrl = 'https://github.com/vbc-official/sls-objection-handling-battlecard.git'

$RequiredInputs = @(
    @{ Field = 'Nhật ký lý do từ chối & Deal thua'; Detail = 'Top 10 câu từ chối thường gặp nhất từ bản ghi âm cuộc gọi, lịch sử chat và dữ liệu Closed-Lost trên CRM.' },
    @{ Field = 'Thông tin đối thủ cạnh tranh chính'; Detail = '3-5 đối thủ trực tiếp: bảng giá, tính năng nổi bật, điểm yếu thực tế, đánh giá từ khách hàng cũ.' },
    @{ Field = 'Điểm khác biệt độc tôn (USP)'; Detail = 'Những giá trị sản phẩm/dịch vụ của mình làm tốt hơn đối thủ kèm bằng chứng xác thực.' },
    @{ Field = 'Chính sách linh hoạt thương mại'; Detail = 'Các phương án thay thế giảm giá (chia kỳ thanh toán, gói khởi đầu nhỏ hơn, tặng kèm dịch vụ triển khai).' }
)
$Checklist = @(
    'Bộ kịch bản xử lý 10+ lời từ chối phổ biến theo mô hình 4 bước (Giá, Ngân sách, Trì hoãn, Thẩm quyền).',
    '3-5 Competitor Battlecards ngắn gọn 1 trang cho các đối thủ trực tiếp.',
    'Danh sách các phương án nhượng bộ thay thế cho giảm giá (Give-Get Playbook).',
    'Phiếu chấm điểm diễn tập Role-play xử lý từ chối cho đội Sales.'
)

$WorkflowSteps = @(
    @{ Step = 'Phân loại nhóm từ chối và đối thủ trọng tâm'; Actions = @('Gom các lời từ chối thực tế vào 4 nhóm chính: Giá cả & Ngân sách, Thời điểm & Độ ưu tiên, Niềm tin & Rủi ro, Đối thủ cạnh tranh.', 'Xác định 3-5 đối thủ xuất hiện nhiều nhất trong các thương vụ để lập Battlecard riêng cho từng đối thủ.') },
    @{ Step = 'Thiết kế kịch bản phản hồi theo quy trình 4 bước'; Actions = @('Bước 1 (Đồng cảm): Công nhận góc nhìn của khách hàng không tranh cãi; Bước 2 (Cô lập): Đặt câu hỏi kiểm tra xem đây có phải rào cản duy nhất không.', 'Bước 3 (Tái định khung): Chuyển trọng tâm từ ''Chi phí bỏ ra'' sang ''Tổng chi phí sở hữu (TCO) hoặc giá trị thu về''; Bước 4 (Xác nhận): Hỏi lại mức độ giải tỏa của khách hàng.') },
    @{ Step = 'Xây dựng Thẻ chiến đấu đối thủ (Competitor Battlecard)'; Actions = @('Liệt kê so sánh khách quan điểm mạnh/điểm yếu của đối thủ (tuyệt đối không bịa đặt hoặc nói xấu vi phạm Luật Cạnh tranh).', 'Soạn các ''Câu hỏi gài bẫy tích cực'' (Trap Questions) giúp khách hàng tự nhận ra tiêu chí quan trọng mà đối thủ còn thiếu.') },
    @{ Step = 'Xây dựng phương án xử lý từ chối trì hoãn và cắt giảm giá'; Actions = @('Chuẩn bị bộ câu hỏi phân biệt ''Lý do thật'' với ''Lý do thoái thác lịch sự'' khi khách nói ''Để anh/chị suy nghĩ thêm''.', 'Đưa ra quy tắc ''Give-Get'': Nếu khách yêu cầu giảm giá hoặc ưu đãi thêm, Sales chỉ nhượng bộ khi nhận lại cam kết tương ứng (ký sớm trong tháng, thanh toán 100%, làm case study).') },
    @{ Step = 'Đóng gói và diễn tập Role-play định kỳ'; Actions = @('Lưu Battlecard ở định dạng dễ tra cứu nhanh trong 10 giây ngay trên CRM hoặc Notion khi đang gọi điện.', 'Tổ chức buổi diễn tập Role-play 30 phút hàng tuần để đội Sales phản xạ tự nhiên với các tình huống khó.') }
)
$Rules = @(
    'Nguyên tắc Give-Get: Không bao giờ giảm giá đơn phương mà không có điều kiện đi kèm (Ví dụ: Giảm 5% nếu ký trước ngày 25 và thanh toán 100% một lần).',
    'Quy tắc Cô lập từ chối: Trước khi giải thích bất kỳ điều gì về giá, luôn hỏi ''Giả sử bài toán ngân sách được giải quyết phù hợp, giải pháp bên em đã đáp ứng 100% yêu cầu kỹ thuật của anh/chị chưa?''.',
    'Chuẩn mực cạnh tranh: Chỉ dùng thông tin công khai hoặc trải nghiệm được kiểm chứng khi nói về đối thủ; tập trung vào sự phù hợp của giải pháp với khách hàng.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Bộ thẻ xử lý từ chối giá, đối thủ và trì hoãn (Battlecard)'
            Category = 'Bán hàng B2B/B2C, CRM & Chăm sóc Khách hàng'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Playbook' {
        Write-Output "Playbook for $SkillSlug ($SkillId)"
        for ($i = 0; $i -lt $WorkflowSteps.Count; $i++) {
            Write-Output ("{0}. {1}" -f ($i + 1), $WorkflowSteps[$i].Step)
            foreach ($act in $WorkflowSteps[$i].Actions) { Write-Output "   - $act" }
        }
        Write-Output "Rules:"
        foreach ($r in $Rules) { Write-Output "  * $r" }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
