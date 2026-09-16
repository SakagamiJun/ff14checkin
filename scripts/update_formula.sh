#!/usr/bin/env bash
set -euo pipefail

TAP_DIR="${TAP_DIR:?TAP_DIR must be set}"
VERSION="${VERSION:?VERSION must be set}"
CLEAN_VERSION="${VERSION#v}"

DARWIN_ARM64_SHA="${DARWIN_ARM64_SHA:-0000000000000000000000000000000000000000000000000000000000000000}"
LINUX_AMD64_SHA="${LINUX_AMD64_SHA:-0000000000000000000000000000000000000000000000000000000000000000}"

FORMULA_DIR="${TAP_DIR}/Formula"
mkdir -p "$FORMULA_DIR"
FORMULA_FILE="${FORMULA_DIR}/ff14checkin.rb"

cat <<EOF > "$FORMULA_FILE"
class Ff14checkin < Formula
  desc "FF14 盛大自动签到工具"
  homepage "https://github.com/SakagamiJun/ff14checkin"
  version "${CLEAN_VERSION}"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/SakagamiJun/ff14checkin/releases/download/v#{version}/ff14checkin-v#{version}-darwin-arm64.tar.gz"
      sha256 "${DARWIN_ARM64_SHA}"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/SakagamiJun/ff14checkin/releases/download/v#{version}/ff14checkin-v#{version}-linux-amd64.tar.gz"
      sha256 "${LINUX_AMD64_SHA}"
    end
  end

  def install
    bin.install "ff14checkin"
  end

  test do
    assert_match "ff14checkin", shell_output("#{bin}/ff14checkin --version")
  end
end
EOF

echo "==> Successfully wrote Homebrew formula to ${FORMULA_FILE}"
