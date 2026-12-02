#!/bin/bash
# MotionLayer PC 앱 맥 설치 스크립트
# 사용: curl -fsSL https://raw.githubusercontent.com/UHI-team/motionlayer-pc/main/install.sh | bash
set -euo pipefail

URL="https://github.com/UHI-team/motionlayer-pc/releases/latest/download/MotionLayer-mac.dmg"
DEST="${MOTIONLAYER_INSTALL_DIR:-/Applications}"   # 시험할 때만 다른 폴더를 준다
APP="MotionLayer.app"

echo "MotionLayer PC 앱 설치를 시작합니다."

if [ "$(uname -s)" != "Darwin" ]; then
  echo "[멈춤] 이 스크립트는 맥용입니다. 윈도우는 README의 PowerShell 명령을 쓰세요." >&2; exit 1
fi
if [ "$(uname -m)" != "arm64" ]; then
  echo "[멈춤] 애플 실리콘(M1 이상) 맥만 지원합니다. 이 맥은 $(uname -m) 입니다." >&2; exit 1
fi

TMP="$(mktemp -d)"
MNT="$TMP/mnt"
cleanup() { hdiutil detach "$MNT" -quiet >/dev/null 2>&1 || true; rm -rf "$TMP"; }
trap cleanup EXIT

echo "[1/4] 설치 파일 내려받는 중..."
curl -fL --progress-bar "$URL" -o "$TMP/MotionLayer.dmg"

echo "[2/4] 디스크 이미지 여는 중..."
mkdir -p "$MNT"
hdiutil attach "$TMP/MotionLayer.dmg" -nobrowse -readonly -mountpoint "$MNT" -quiet

if [ "$DEST" = "/Applications" ] && pgrep -x MotionLayer >/dev/null 2>&1; then
  echo "      실행 중인 MotionLayer를 닫습니다."
  osascript -e 'quit app "MotionLayer"' >/dev/null 2>&1 || true
  sleep 2
  pkill -x MotionLayer >/dev/null 2>&1 || true
fi

echo "[3/4] $DEST 에 복사하는 중..."
mkdir -p "$DEST"
rm -rf "${DEST:?}/$APP"
ditto "$MNT/$APP" "$DEST/$APP"
xattr -dr com.apple.quarantine "$DEST/$APP" 2>/dev/null || true

echo "[4/4] 설치 완료: $DEST/$APP"
if [ "$DEST" = "/Applications" ]; then
  open "$DEST/$APP"
  echo
  echo "처음 실행이면 '시스템 설정 > 개인정보 보호 및 보안 > 손쉬운 사용'에서 MotionLayer를 켜야 슬라이드 넘김 키가 들어갑니다."
  echo "이미 목록에 있는데 넘김이 안 되면 MotionLayer를 껐다 다시 켜 주세요."
fi
