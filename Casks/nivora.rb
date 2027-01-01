# Copyright 2027 Zyvor AI Labs · https://zyvor.dev
# SPDX-License-Identifier: LicenseRef-Zyvor-Production-2.0

# Notarized Nivora 0.5.6 from github.com/zyvorai/nivora releases.
cask "nivora" do
  version "0.5.6"
  sha256  "2cbb7b9080a4d66615e38348582847afd92b3cf48dbfd2c95833b65265fac8de"

  url "https://github.com/zyvorai/nivora/releases/download/v#{version}/Nivora-#{version}.dmg"
  name "Nivora"
  desc "Native application and network intelligence, observe-first"
  homepage "https://zyvorai.github.io/nivora/"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Nivora.app"

  zap trash: [
    "~/.local/share/nivora",
    "~/Library/Group Containers/group.dev.zyvor.nivora",
  ]

  caveats <<~EOS
    Nivora is signed and notarized by Apple.
    A commercial license is required to run it. For a 30-day trial key, email sales@zyvor.dev. Licences: https://zyvor.dev/buy
    Install notes: https://github.com/zyvorai/nivora/blob/main/docs/INSTALL.md
  EOS
end
