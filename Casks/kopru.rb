cask "kopru" do
  version "1.0.0"
  sha256 "e04dd02ea1ef62c57c2638405239b2dc446cc5d99fc8d415f6ae80b80d45226d"

  url "https://github.com/Irfanwani/kopru/releases/download/v#{version}/Kopru-#{version}.dmg"
  name "Köprü"
  desc "On-device realtime English–Turkish translator for live calls"
  homepage "https://github.com/Irfanwani/kopru"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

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
