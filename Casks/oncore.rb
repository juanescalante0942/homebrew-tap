cask "oncore" do
  version "1.8.23"
  sha256 "50f15dcd844b430abc06d944244d995b043ca1ff60c6a6c417305772e5cfa1ef"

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
