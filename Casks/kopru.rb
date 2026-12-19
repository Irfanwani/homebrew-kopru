cask "kopru" do
  version "1.0.0"
  sha256 "b76f2e1e0c86e7276e0d9f35979b633aa731da95da6d53a28f75b03dec88d6cc"

  url "https://github.com/Irfanwani/kopru/releases/download/v#{version}/Kopru-#{version}.dmg"
  name "Köprü"
  desc "On-device realtime English–Turkish translator for live calls"
  homepage "https://github.com/Irfanwani/kopru"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :tahoe"
  depends_on arch: :arm64

  app "Kopru.app"

  caveats <<~EOS
    Köprü is ad-hoc signed and not notarized. On first launch, macOS may ask you
    to approve it under System Settings → Privacy & Security. After installing
    an update, you may need to allow Microphone access for Köprü again because
    the ad-hoc signature changes with each build.

    The first session downloads the on-device English and Turkish speech and
    translation models if they are not installed yet.
  EOS
end
