cask "oncore" do
  version "1.8.22"
  sha256 "54bc4d060c4a9011999145d11b140a22b5ab29dfc90f6effad1593dc1cbc6389"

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
