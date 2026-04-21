# create_empty_named_files.ps1
# "데브옵스 과정" 폴더에 '빈 파일' 이름으로 확장자와 버전이 다른 5개의 빈 파일을 생성하는 스크립트.

$targetDir = $PSScriptRoot
if (-not $targetDir) { $targetDir = Split-Path -Parent $MyInvocation.MyCommand.Path }

Write-Output "Target directory: $targetDir"

$files = @(
    '빈 파일_v1.0.txt',
    '빈 파일_v1.0.md',
    '빈 파일_v2.0.json',
    '빈 파일_v1.1.yaml',
    '빈 파일_v0.1.ps1'
)

foreach ($f in $files) {
    $path = Join-Path $targetDir $f
    if (Test-Path $path) {
        Write-Output "Exists:  $path (skipped)"
    } else {
        New-Item -ItemType File -Path $path -Force | Out-Null
        Write-Output "Created: $path"
    }
}

Write-Output "완료: $($files.Count) 파일 처리됨."
