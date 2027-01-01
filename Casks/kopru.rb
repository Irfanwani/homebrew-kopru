cask "kopru" do
  version "1.3.0"
  sha256 "a8809536317935bc6eb1aa3fcd8b1bf6701be484f7ee048f42441e1e3d13178f"

  url "https://github.com/Irfanwani/kopru/releases/download/v#{version}/Kopru-#{version}.dmg"
  name "Köprü"
  desc "On-device realtime English–Turkish/Indonesian call translator"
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

    The first session downloads the on-device speech and translation models for
    English and your partner language (Turkish or Indonesian) if they are not
    installed yet.
  EOS
end
