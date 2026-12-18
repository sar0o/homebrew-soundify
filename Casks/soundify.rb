cask "soundify" do
  version "0.5.12"
  sha256 "8d54008e399fb1339ffe52b82ba576a8197602d4b060d96b12b53cf84dcb6c12"

  url "https://github.com/sar0o/soundify-releases/releases/download/v#{version}/Soundify-macos.zip"
  name "Soundify"
  desc "Plays Spotify and SoundCloud in one window and one queue"
  homepage "https://github.com/sar0o/soundify-releases"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on :macos

  app "Soundify.app"

  # Uygulama Apple Developer ID ile imzalı değil (ad-hoc imza). Karantina etiketi kalırsa macOS
  # açmayı reddeder ve kullanıcı Ayarlar'dan "Yine de aç" demek zorunda kalır. Soundify kendi
  # güncellemesinde de aynı etiketi siliyor (src/update.rs).
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Soundify.app"]
  end

  zap trash: [
    "~/Library/Application Support/soundify",
    "~/Library/Saved Application State/com.sar0o.soundify.savedState",
  ]
end
