class Winjump < Formula
  desc "Jump to macOS apps and cycle their windows with a hotkey"
  homepage "https://github.com/paulcoding810/win-jump"
  url "https://github.com/paulcoding810/win-jump/releases/download/v0.2.1/winjump-0.2.1-macos.tar.gz"
  sha256 "298824722034239acf4f165915afda3d3e6728d320c220898f768a5be443f6fc"
  license "MIT"

  depends_on :macos

  def install
    bin.install "winjump"
  end

  def caveats
    <<~EOS
      Start WinJump now and at login:
        winjump start

      After 'brew upgrade winjump', run:
        winjump restart
      Window cycling needs Accessibility; re-grant it after upgrades with
        winjump trust
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/winjump version")
  end
end
