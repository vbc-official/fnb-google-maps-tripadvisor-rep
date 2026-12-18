<#
.SYNOPSIS
PowerShell runner for standalone skill repository fnb-google-maps-tripadvisor-rep.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/fnb-google-maps-tripadvisor-rep'
)

$ErrorActionPreference = 'Stop'
$SkillId = '319'
$SkillSlug = 'fnb-google-maps-tripadvisor-rep'
$RepoUrl = 'https://github.com/vbc-official/fnb-google-maps-tripadvisor-rep.git'

$RequiredInputs = @(
    @{ Field = 'Thông tin hồ sơ Google/TripAdvisor'; Detail = 'Điểm số hiện tại, tổng số lượt đánh giá và các nền tảng trọng yếu (Google Maps, TripAdvisor, Booking, Agoda, Foody).' },
    @{ Field = 'Nội dung các review tiêu cực cần xử lý'; Detail = 'Nguyên văn các bình luận 1-3 sao gần nhất kèm bối cảnh thực tế đã xảy ra tại quán/khách sạn.' },
    @{ Field = 'Chính sách bù đắp dịch vụ (Recovery)'; Detail = 'Mức ngân sách hoặc quyền hạn của quản lý để mời lại khách trải nghiệm, hoàn tiền hoặc tặng voucher xin lỗi.' },
    @{ Field = 'Điểm chạm thu thập đánh giá'; Detail = 'Các vị trí có thể đặt mã QR xin đánh giá (hóa đơn, bàn ăn, quầy lễ tân, tin nhắn Zalo sau check-out).' }
)
$Checklist = @(
    'Bộ 10 mẫu kịch bản phản hồi review tiêu cực theo từng tình huống (món dở, đợi lâu, thái độ nhân viên, giá cao, review nhầm/ảo).',
    'Bộ mẫu phản hồi review 4-5 sao tối ưu từ khóa Local SEO cho Google Maps và TripAdvisor.',
    'Quy trình xử lý khi gặp bão đánh giá 1 sao (Review Bombing) và hướng dẫn báo cáo vi phạm lên Google.',
    'Thiết kế quy trình 3 bước xin đánh giá tự nhiên tại điểm chạm quầy lễ tân / thanh toán.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Quản trị đánh giá Google Maps, TripAdvisor và phản hồi review tiêu cực'
            Category = 'F&B, Nhà hàng, Khách sạn & Du lịch'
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
