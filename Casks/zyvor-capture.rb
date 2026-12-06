# Copyright 2026 Zyvor AI Labs · https://zyvor.dev
# SPDX-License-Identifier: LicenseRef-Zyvor-Production-2.0

# Notarized Zyvor Capture from github.com/zyvorai/capture releases.
cask "zyvor-capture" do
  version "0.6.3"
  sha256  "a600d6c6dab4e29114e8472f3f4e1acb4ec1917d6d237d97ab17c24cbf4bc0df"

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
