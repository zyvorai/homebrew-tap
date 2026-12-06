# Copyright 2026 Zyvor AI Labs · https://zyvor.dev
# SPDX-License-Identifier: LicenseRef-Zyvor-Production-2.0

# Notarized ClipSense 0.2.0 from github.com/zyvorai/clipsense releases.
cask "clipsense" do
  version "0.3.0"
  sha256  "993df533103adb9deac6dd9d5d3b6a86a7107166b2729c67561b6c87fcd6fb14"

  url "https://github.com/zyvorai/clipsense/releases/download/v#{version}/ClipSense-#{version}.dmg"
  name "ClipSense"
  desc "Content-aware clipboard manager: redact, pretty-print and decode what you copy"
  homepage "https://zyvorai.github.io/clipsense/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "ClipSense.app"

  zap trash: [
    "~/Library/Application Support/ClipSense",
    "~/Library/Preferences/dev.zyvor.clipsense.plist",
  ]

  caveats <<~EOS
    ClipSense is signed and notarized by Apple and needs macOS 27 or later.
    30-day trial key: sales@zyvor.dev. Paid licences are not on sale yet.
    Install notes: https://github.com/zyvorai/clipsense/blob/main/docs/INSTALL.md
  EOS
end
