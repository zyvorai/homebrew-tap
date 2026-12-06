# Copyright 2026 Zyvor AI Labs · https://zyvor.dev
# SPDX-License-Identifier: LicenseRef-Zyvor-Production-2.0

# Notarized Zyvor Capture from github.com/zyvorai/capture releases.
cask "zyvor-capture" do
  version "0.6.1"
  sha256  "280c35301d2f81101895702db0558de9215bbab349aa09fa239fdd88d87f7caf"

  url "https://github.com/zyvorai/capture/releases/download/v#{version}/ZyvorCapture-#{version}.dmg"
  name "Zyvor Capture"
  desc "Screen recorder, screenshot and video editor for the menu bar"
  homepage "https://zyvorai.github.io/capture/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "ZyvorCapture.app"

  zap trash: [
    "~/Library/Application Support/Zyvor Capture",
    "~/Library/Preferences/dev.zyvor.capture.plist",
  ]

  caveats <<~EOS
    Zyvor Capture is signed and notarized by Apple and needs macOS 27 or later.
    30-day trial key: sales@zyvor.dev.
  EOS
end
