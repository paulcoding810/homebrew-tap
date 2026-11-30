cask "postguy" do
  arch arm: "aarch64", intel: "x64"

  version "0.2.0"
  sha256 arm:   "a876ad8f50060540a6916b98e9f8d0436b2c7152f9b33471841a41a541bec8f9",
         intel: "d740ed5ddf1bbe1999df70078dd1a8d9209cd0612e6de0212f54ae682d16c8ac"

  url "https://github.com/paulcoding810/postguy/releases/download/v#{version}/Postguy_#{version}_#{arch}.dmg"
  name "Postguy"
  desc "Local-first desktop API workspace"
  homepage "https://postguy.paulcoding.com/"

  auto_updates true
  depends_on :macos

  app "Postguy.app"

  zap trash: [
    "~/Library/Application Support/com.postguy.app",
    "~/Library/Caches/com.postguy.app",
    "~/Library/Preferences/com.postguy.app.plist",
    "~/Library/Saved Application State/com.postguy.app.savedState",
    "~/Library/WebKit/com.postguy.app",
  ]
end
