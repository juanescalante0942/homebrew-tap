cask "oncore" do
  version "1.8.20"
  sha256 "0517a1a3abe4e11c04aab410aaf423dcefa3d69fc53275920c0aa395337648c0"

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
