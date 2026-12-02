# MotionLayer PC 앱 윈도우 설치 스크립트
# 사용(PowerShell): irm https://raw.githubusercontent.com/UHI-team/motionlayer-pc/main/install.ps1 | iex
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'   # 진행 막대를 끄면 내려받기가 훨씬 빨라진다
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

$url = 'https://github.com/UHI-team/motionlayer-pc/releases/latest/download/MotionLayer-windows.msi'
$msi = Join-Path $env:TEMP 'MotionLayer-windows.msi'

Write-Host 'MotionLayer PC 앱 설치를 시작합니다.'

Write-Host '[1/3] 설치 파일 내려받는 중... (약 90MB)'
Invoke-WebRequest -Uri $url -OutFile $msi -UseBasicParsing

Get-Process -Name 'MotionLayer' -ErrorAction SilentlyContinue | Stop-Process -Force -ErrorAction SilentlyContinue

Write-Host '[2/3] 설치 중... (관리자 권한 없이 내 계정에만 설치됩니다)'
$p = Start-Process -FilePath 'msiexec.exe' -ArgumentList @('/i', "`"$msi`"", '/passive', '/norestart') -Wait -PassThru
if ($p.ExitCode -ne 0 -and $p.ExitCode -ne 3010) {
    throw "설치에 실패했습니다 (msiexec 종료 코드 $($p.ExitCode))."
}
Remove-Item $msi -ErrorAction SilentlyContinue

Write-Host '[3/3] 실행합니다.'
$exe = @(
    (Join-Path $env:LOCALAPPDATA 'MotionLayer\MotionLayer.exe'),
    (Join-Path $env:LOCALAPPDATA 'Programs\MotionLayer\MotionLayer.exe'),
    (Join-Path $env:ProgramFiles 'MotionLayer\MotionLayer.exe')
) | Where-Object { Test-Path $_ } | Select-Object -First 1
if (-not $exe) {
    $exe = Get-ChildItem -Path $env:LOCALAPPDATA -Filter 'MotionLayer.exe' -Recurse -ErrorAction SilentlyContinue | Select-Object -First 1 -ExpandProperty FullName
}
if ($exe) {
    Start-Process -FilePath $exe
    Write-Host "설치 완료: $exe"
} else {
    Write-Host '설치 완료. 시작 메뉴에서 MotionLayer를 실행하세요.'
}
Write-Host '방화벽 허용 창이 뜨면 "개인 네트워크"를 허용해야 같은 와이파이의 폰이 연결됩니다.'
