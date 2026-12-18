cask "oncore" do
  version "1.8.24"
  sha256 "f56961c4d4982e039722d3fe972ccbdacd2f6a49859732c706c8d5dadcb1fb72"

  url "https://github.com/juanescalante0942/oncore-releases/releases/download/mac-v#{version}/Oncore-#{version}-mac-arm64.dmg"
  name "Oncore"
  desc "Floating lyrics companion for Spotify and Apple Music"
  homepage "https://oncore-lyrics.vercel.app"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Oncore.app"

  caveats <<~EOS
    This build is ad-hoc signed and is not Apple-notarized.
    macOS security prompts still apply.
  EOS
end
