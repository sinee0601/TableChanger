# build.ps1 - 모듈을 KernelSU 설치용 zip 으로 패키징
# Compress-Archive 는 zip 내부 경로에 역슬래시(\)를 넣어 모듈 설치를 깨뜨리므로,
# 정슬래시(/) 경로로 직접 zip 엔트리를 만든다. 스크립트는 LF 로 저장.
$ErrorActionPreference = "Stop"
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem

$root = $PSScriptRoot
$out  = Join-Path $root "kakao_tablet_spoof.zip"

# zip 에 넣을 파일 목록 (zip 내부 경로 = 정슬래시)
$files = @(
    "module.prop",
    "system.prop",
    "service.sh",
    "customize.sh",
    "META-INF/com/google/android/update-binary",
    "META-INF/com/google/android/updater-script"
)

# LF 로 저장해야 하는 셸/텍스트 파일
$lfFiles = @("service.sh","customize.sh","system.prop","module.prop",
             "META-INF/com/google/android/update-binary",
             "META-INF/com/google/android/updater-script")

if (Test-Path $out) { Remove-Item $out -Force }

$fs  = [System.IO.File]::Open($out, [System.IO.FileMode]::Create)
$zip = New-Object System.IO.Compression.ZipArchive($fs, [System.IO.Compression.ZipArchiveMode]::Create)
try {
    foreach ($rel in $files) {
        $src = Join-Path $root ($rel -replace '/', '\')
        if (-not (Test-Path $src)) { throw "누락된 파일: $src" }

        $entry  = $zip.CreateEntry($rel, [System.IO.Compression.CompressionLevel]::Optimal)
        $writer = New-Object System.IO.StreamWriter($entry.Open())
        try {
            $text = [System.IO.File]::ReadAllText($src)
            if ($lfFiles -contains $rel) { $text = $text -replace "`r`n", "`n" }
            $writer.Write($text)
        } finally { $writer.Dispose() }
    }
} finally {
    $zip.Dispose()
    $fs.Dispose()
}

Write-Host "완료: $out"
Write-Host "이 zip 을 기기로 옮겨 KernelSU 매니저 > 모듈 > 설치 로 플래시하세요."
