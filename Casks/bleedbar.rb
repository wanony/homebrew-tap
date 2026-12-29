cask "bleedbar" do
  version "0.1.2"
  sha256 "c3c7b04c146052a895ae1e978b173715790fede48617b721bd1f149376f6689f"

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
