# Copyright 2026 Zyvor AI Labs · https://zyvor.dev
# SPDX-License-Identifier: LicenseRef-Zyvor-Production-2.0

# Notarized Port Dashboard 1.0.0 from github.com/zyvorai/port-dashboard releases.
cask "port-dashboard" do
  version "1.0.0"
  sha256  "94a1d8fb57de8692c89fe21cc6fa9b726114aad55d714f316dc70df7e5dc25f7"

  url "https://github.com/zyvorai/port-dashboard/releases/download/v#{version}/PortDashboard-#{version}.dmg"
  name "Port Dashboard"
  desc "Menu-bar app that lists listening ports and safely stops their processes"
  homepage "https://zyvorai.github.io/port-dashboard/"

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "PortDashboard.app"

  zap trash: "~/Library/Preferences/dev.zyvor.ports.plist"

  caveats <<~EOS
    Port Dashboard is signed and notarized by Apple. A licence is required: sales@zyvor.dev.
    It lives in the menu bar (no Dock icon). Install notes: https://github.com/zyvorai/port-dashboard/blob/main/docs/INSTALL.md
  EOS
end
