cask "postguy" do
  arch arm: "aarch64", intel: "x64"

  version "0.3.0"
  sha256 arm:   "23d43068f705c91535edfea0eda3398339fcba2679605d275bbe5d127a487393",
         intel: "cc3f3c9251fe43cdb13eacd8eb87ec2ca9482f42c5be01672c63b79642c9f888"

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
