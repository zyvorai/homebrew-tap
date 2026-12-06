# Copyright 2026 Zyvor AI Labs · https://zyvor.dev
# SPDX-License-Identifier: LicenseRef-Zyvor-Production-2.0

# Homebrew cask: Agent Sandboxes.app (menu-bar app).
cask "agent-sandboxes" do
  version "0.6.1"
  sha256 "8609f6bb8b92ce168011aa7495f4b3de7815c36c7aafcb535d371ab36c105c03"

  url "https://github.com/zyvorai/agent-sandboxes/releases/download/v#{version}/Agent-Sandboxes-#{version}.dmg"
  name "Agent Sandboxes"
  desc "Run a coding agent in a disposable VM, review the diff, keep or discard"
  homepage "https://zyvorai.github.io/agent-sandboxes/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "AgentSandboxes.app"

  zap trash: [
    "~/Library/Application Support/Agent Sandboxes",
    "~/Library/Preferences/dev.zyvor.agent-sandboxes.plist",
  ]

  caveats <<~EOS
    Agent Sandboxes is signed and notarized by Apple. It is a paid app with a 30-day trial and never disables a feature.
    30-day trial key or a licence: sales@zyvor.dev
  EOS
end
