# MotionLayer PC 앱 설치

폰을 움직여 PC 발표(PowerPoint 등)를 넘기는 **MotionLayer**의 PC 앱 설치 파일입니다.
명령어 한 줄이면 내려받기부터 설치와 실행까지 끝납니다. 이 저장소에는 설치 파일과 설치 스크립트만 있고, 소스 코드는 없습니다.

## 맥 (애플 실리콘 M1 이상)

터미널을 열고 다음 한 줄을 붙여 넣습니다.

```bash
curl -fsSL https://raw.githubusercontent.com/UHI-team/motionlayer-pc/main/install.sh | bash
```

- `/Applications/MotionLayer.app`에 설치하고 바로 실행합니다.
- 처음에는 **시스템 설정 > 개인정보 보호 및 보안 > 손쉬운 사용**에서 MotionLayer를 켜야 넘김 키가 들어갑니다.

## 윈도우 10·11

PowerShell을 열고(시작 메뉴에서 "PowerShell") 다음 한 줄을 붙여 넣습니다.

```powershell
irm https://raw.githubusercontent.com/UHI-team/motionlayer-pc/main/install.ps1 | iex
```

- 관리자 권한 없이 내 계정에만 설치하고 바로 실행합니다. 시작 메뉴와 바탕화면에 바로 가기가 생깁니다.
- 방화벽 허용 창이 뜨면 **개인 네트워크**를 허용합니다(같은 와이파이의 폰이 연결되도록).

## 설치 뒤

1. PC 앱 화면의 QR을 폰 앱(발표 탭)으로 찍어 연결합니다.
2. 발표 파일을 슬라이드 쇼로 열고 폰으로 휙 하면 다음 장으로 넘어갑니다.

## 파일

[Releases](https://github.com/UHI-team/motionlayer-pc/releases/latest)에서 직접 받을 수도 있습니다.

| 파일 | 용도 |
|---|---|
| `MotionLayer-mac.dmg` | 맥 설치 파일 |
| `MotionLayer-windows.msi` | 윈도우 설치 파일 |

설치 파일은 팀 코드 저장소의 GitHub Actions(`desktop-release.yml`)로 최종 코드에서 만들었습니다. 코드 서명 인증서가 없어, 파일을 브라우저로 직접 받아 열면 처음에 경고가 뜰 수 있습니다. 위의 한 줄 명령으로 설치하면 이 경고 없이 설치됩니다.

UHI팀 · 2026-2 고급모바일프로그래밍
