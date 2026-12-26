# Copyright 2026 Zyvor AI Labs · https://zyvor.dev
# SPDX-License-Identifier: LicenseRef-Zyvor-Production-2.0

cask "teryon" do
  version "0.26.0"
  sha256  "59691783dcb5d6c36d9350c3e14357b8f6aa0683346b3edba83ec2995ef66d8b"

  url "https://github.com/zyvorai/teryon/releases/download/v#{version}/TERYON-#{version}.dmg"
  name "TERYON"
  desc "Persistent remote shells over OpenSSH with a native desktop app"
  homepage "https://zyvorai.github.io/teryon/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on :macos

  app "TERYON.app"
  binary "#{appdir}/TERYON.app/Contents/MacOS/teryon"

  zap trash: "~/.teryon"
end
