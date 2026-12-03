#!/usr/bin/env bash
# Vexa installer — https://github.com/VexaPanelOrg/install
#
#   bash <(curl -Ls https://raw.githubusercontent.com/VexaPanelOrg/install/main/install.sh)
#
# Installs (or updates) the vexa binary, then runs `vexa setup` the first time.
set -Eeuo pipefail

REPO="VexaPanelOrg/install"
BIN="/usr/local/bin/vexa"
CONFIG="/etc/vexa/config.json"

if [ -t 1 ] && [ -z "${NO_COLOR:-}" ]; then
  B=$'\033[1m' D=$'\033[2m' X=$'\033[0m' P=$'\033[1;38;5;99m' G=$'\033[32m' E=$'\033[31m' Y=$'\033[33m'
else
  B='' D='' X='' P='' G='' E='' Y=''
fi
FRAMES=(⠋ ⠙ ⠹ ⠸ ⠼ ⠴ ⠦ ⠧ ⠇ ⠏)

ok()   { printf '  %s✓%s %-32s %s%s%s\n' "$G" "$X" "$1" "$D" "${2:-}" "$X"; }
warn() { printf '  %s!%s %s\n' "$Y" "$X" "$*"; }
die()  { printf '\n  %s✗ %s%s\n\n' "$E" "$*" "$X" >&2; exit 1; }

# run "title" command... — spinner while it works, its output only on failure
run() {
  local title=$1; shift
  local log; log=$(mktemp)
  ( "$@" ) >"$log" 2>&1 &
  local pid=$! i=0
  if [ -t 1 ]; then
    while kill -0 "$pid" 2>/dev/null; do
      printf '\r  %s%s%s %s' "$P" "${FRAMES[i++ % 10]}" "$X" "$title"
      sleep 0.08
    done
    printf '\r\033[2K'
  fi
  if wait "$pid"; then rm -f "$log"; return 0; fi
  printf '  %s✗%s %s\n' "$E" "$X" "$title"
  tail -n 15 "$log" | sed 's/^/    /'
  rm -f "$log"
  exit 1
}

bar() { local s='' k; for ((k = 0; k < $1; k++)); do s+='━'; done; printf '%s' "$s"; }
mb() { awk -v b="$1" 'BEGIN { printf "%.1f", b / 1048576 }'; }

# download "title" url file — a progress bar with percent and MB on a terminal
download() {
  local title=$1 url=$2 out=$3
  if [ ! -t 1 ]; then
    curl -fsSL --retry 3 -o "$out" "$url" || die "Download failed. Check the server's internet connection and try again."
    return 0
  fi
  local total
  total=$(curl -fsSLI --retry 3 "$url" 2>/dev/null | tr -d '\r' | awk 'tolower($1) == "content-length:" { n = $2 } END { print n + 0 }')
  local log; log=$(mktemp)
  curl -fsSL --retry 3 -o "$out" "$url" 2>"$log" &
  local pid=$! i=0 have pct fill w=24
  while kill -0 "$pid" 2>/dev/null; do
    have=$(stat -c %s "$out" 2>/dev/null || echo 0)
    if [ "$total" -gt 0 ]; then
      pct=$((have * 100 / total))
      if [ "$pct" -gt 100 ]; then pct=100; fi
      fill=$((pct * w / 100))
      printf '\r  %s%s%s %s  %s%s%s%s%s %3d%%  %s%s / %s MB%s\033[K' "$P" "${FRAMES[i++ % 10]}" "$X" "$title" \
        "$P" "$(bar "$fill")" "$D" "$(bar $((w - fill)))" "$X" "$pct" "$D" "$(mb "$have")" "$(mb "$total")" "$X"
    else
      printf '\r  %s%s%s %s  %s%s MB%s\033[K' "$P" "${FRAMES[i++ % 10]}" "$X" "$title" "$D" "$(mb "$have")" "$X"
    fi
    sleep 0.1
  done
  printf '\r\033[2K'
  if wait "$pid"; then rm -f "$log"; return 0; fi
  printf '  %s✗%s %s\n' "$E" "$X" "$title"
  tail -n 5 "$log" | sed 's/^/    /'
  rm -f "$log"
  exit 1
}

printf '\n  %s◆%s %sVexa%s  %sinstaller%s\n\n' "$P" "$X" "$B" "$X" "$D" "$X"

# ---------------------------------------------------------------- checks
[ "$(id -u)" -eq 0 ] || die "Run as root:  sudo bash <(curl -Ls https://raw.githubusercontent.com/$REPO/main/install.sh)"
[ "$(uname -s)" = "Linux" ] || die "Vexa runs on Linux servers only."
command -v systemctl >/dev/null || die "systemd is required."

case "$(uname -m)" in
  x86_64 | amd64) ARCH=amd64 ;;
  aarch64 | arm64) ARCH=arm64 ;;
  *) die "Unsupported CPU: $(uname -m) (amd64 and arm64 are supported)" ;;
esac

OS="Linux"
if [ -r /etc/os-release ]; then
  # shellcheck disable=SC1091
  . /etc/os-release
  OS="${PRETTY_NAME:-$ID}"
  case "${ID:-}" in
    ubuntu | debian) ;;
    *) warn "$OS is not tested; Ubuntu 22.04/24.04 or Debian 11/12 is recommended." ;;
  esac
fi
ok "System" "$OS · $ARCH"

# ---------------------------------------------------------------- dependencies
need=()
command -v curl >/dev/null || need+=(curl)
command -v iptables >/dev/null || need+=(iptables)
command -v ss >/dev/null || need+=(iproute2)
command -v sha256sum >/dev/null || need+=(coreutils)
[ -x /usr/sbin/sshd ] || need+=(openssh-server)
if [ ${#need[@]} -gt 0 ]; then
  command -v apt-get >/dev/null || die "Please install: ${need[*]}"
  run "Installing ${need[*]}" bash -c "export DEBIAN_FRONTEND=noninteractive; apt-get update -qq && apt-get install -y -qq ${need[*]} ca-certificates"
  ok "Dependencies" "${need[*]}"
else
  ok "Dependencies" "already present"
fi

# ---------------------------------------------------------------- download
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT
URL="https://github.com/$REPO/releases/latest/download/vexa-linux-$ARCH"
download "Downloading Vexa" "$URL" "$TMP/vexa"
curl -fsSL --retry 3 -o "$TMP/vexa.sha256" "$URL.sha256" || die "Download failed. Check the server's internet connection and try again."
want=$(cut -d' ' -f1 "$TMP/vexa.sha256")
have=$(sha256sum "$TMP/vexa" | cut -d' ' -f1)
[ -n "$want" ] && [ "$want" = "$have" ] || die "Checksum mismatch — the download was discarded. Please try again."
chmod 755 "$TMP/vexa"
VERSION=$("$TMP/vexa" version | awk '{print $2}')
ok "Download" "vexa $VERSION · $(mb "$(stat -c %s "$TMP/vexa")") MB · verified"

install -m 755 "$TMP/vexa" "$BIN.new" && mv -f "$BIN.new" "$BIN"

# ---------------------------------------------------------------- update or first setup
if [ -f "$CONFIG" ] || [ -f /etc/vexa/node.json ]; then
  run "Restarting Vexa" systemctl restart vexa
  ok "Updated" "vexa $VERSION"
  echo
  exec "$BIN" info
fi

echo
if [ -e /dev/tty ] && { : </dev/tty; } 2>/dev/null; then
  exec "$BIN" setup "$@" </dev/tty
else
  exec "$BIN" setup --yes "$@"
fi
