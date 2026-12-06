# Copyright 2026 Zyvor AI Labs · https://zyvor.dev
# SPDX-License-Identifier: LicenseRef-Zyvor-Production-2.0

# Homebrew cask: Focus Profiles.app (menu-bar app).
cask "focus-profiles" do
  version "0.2.1"
  sha256 "05d1ab241fec9b9665009df6d869bf1d7d00af7b9f9e6b1b70ac1b5963d1a5bc"

  url "https://github.com/zyvorai/focus/releases/download/v#{version}/FocusProfiles-#{version}.dmg"
  name "Focus Profiles"
  desc "One hotkey switches window layout, terminals, browser tabs, VPN and kube context"
  homepage "https://zyvorai.github.io/focus/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "FocusProfiles.app"

  zap trash: [
    "~/Library/Application Support/Focus Profiles",
    "~/Library/Preferences/dev.zyvor.focusprofiles.plist",
  ]

  caveats <<~EOS
    Focus Profiles is signed and notarized by Apple. It is a paid app with a 30-day trial and never disables a feature.
    30-day trial key or a licence: sales@zyvor.dev
    Install notes: https://github.com/zyvorai/focus/blob/main/docs/INSTALL.md
  EOS
end
