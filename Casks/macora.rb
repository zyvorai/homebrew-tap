# Copyright 2026 Zyvor AI Labs · https://zyvor.dev
# SPDX-License-Identifier: LicenseRef-Zyvor-Production-2.0

# Homebrew cask: MACORA.app (signed and notarized by Apple) plus the macora CLI on PATH.
# Lives in zyvorai/homebrew-tap.
# Version and sha256 are filled in by scripts/update-homebrew.sh when a release is published.
cask "macora" do
  version "0.6.0"
  sha256 "904c0eb00a1eb4c9589d1fb153ddaa38985105f29f05f1a1eedb65428be3ab81"

  url "https://github.com/zyvorai/zyvor-macora/releases/download/v#{version}/Macora-#{version}.dmg"
  name "MACORA"
  desc "Explains your network and diagnoses why it is slow"
  homepage "https://zyvorai.github.io/zyvor-macora/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Macora.app"
  # The command line tool ships inside the app bundle.
  binary "#{appdir}/Macora.app/Contents/Resources/macora"
  # The app bundle does not ship completion files, so Homebrew generates them from the bundled CLI
  # (always the matching version) and removes them on uninstall.
  generate_completions_from_executable "#{appdir}/Macora.app/Contents/Resources/macora", "completions",
                                       shells: [:bash, :zsh, :fish]

  zap trash: [
    "~/Library/Preferences/dev.zyvor.macora.plist",
    "~/Library/Saved Application State/dev.zyvor.macora.savedState",
  ]
end
