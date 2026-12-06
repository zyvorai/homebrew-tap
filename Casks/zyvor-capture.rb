# Copyright 2026 Zyvor AI Labs · https://zyvor.dev
# SPDX-License-Identifier: LicenseRef-Zyvor-Production-2.0

# Notarized Zyvor Capture from github.com/zyvorai/capture releases.
cask "zyvor-capture" do
  version "0.6.2"
  sha256  "bde3a3090b16ccf971a20670cebca77fc9b85cc30758988c6bd69c6d9bdab766"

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
