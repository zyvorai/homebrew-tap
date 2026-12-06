# Copyright 2026 Zyvor AI Labs · https://zyvor.dev
# SPDX-License-Identifier: LicenseRef-Zyvor-Production-2.0

# Homebrew cask: Velora.app (ad-hoc signed, not notarized DMG from zyvorai/velora releases).
cask "velora" do
  version "0.7.0"
  sha256 "4c7d25f3bb192e8c353772203775fe36e9dc7a3ed77d872df92a890b39fe82bb"

  url "https://github.com/zyvorai/velora/releases/download/v#{version}/Velora-#{version}.dmg"
  name "Velora"
  desc "VMs, MLX models, Kubernetes, FluxVM and Kairon on Apple silicon"
  homepage "https://zyvorai.github.io/velora/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Velora.app"

  zap trash: [
    "~/Library/Application Support/Velora",
    "~/Library/Preferences/dev.zyvor.velora.plist",
    "~/Library/Saved Application State/dev.zyvor.velora.savedState",
  ]

  caveats <<~EOS
    Velora 0.7.0 is ad-hoc signed and not notarized. The first time, right-click
    Velora in Applications and choose Open.
    Velora Pro: ₹7,299 / Mac / year (~US$86).
    Buy:
      Razorpay: https://rzp.io/rzp/cjooj55V
    Docs: https://zyvorai.github.io/velora/#pricing
  EOS
end
