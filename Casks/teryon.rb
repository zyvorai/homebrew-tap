# Copyright 2026 Zyvor AI Labs · https://zyvor.dev
# SPDX-License-Identifier: LicenseRef-Zyvor-Production-2.0

cask "teryon" do
  version "0.25.0"
  sha256  "14aa8e5490b49dd5672feca10e5589a51d1ff7712a26234e64fe21942352aef7"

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
