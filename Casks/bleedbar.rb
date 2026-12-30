cask "bleedbar" do
  version "0.1.3"
  sha256 "01e746083010426673bfc0a30303e8efdea7e2ca7d0ebe73276266f7ecc70571"

  url "https://github.com/wanony/bleedbar/releases/download/v#{version}/BleedBar-v#{version}-macos-arm64.zip"
  name "BleedBar"
  desc "Tiny native menu bar quota monitor for Codex and Antigravity"
  homepage "https://github.com/wanony/bleedbar"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "BleedBar.app"

  zap trash: [
    "~/Library/Application Support/BleedBar",
  ]

  caveats <<~EOS
    BleedBar v#{version} is experimental and ad-hoc signed (not Apple-notarized).
    If macOS Gatekeeper blocks the first launch, open:
      System Settings > Privacy & Security > Open Anyway
    or build from source at https://github.com/wanony/bleedbar.

    Requires installed and signed-in `codex` and/or `agy` CLIs.
  EOS
end
