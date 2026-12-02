class Winjump < Formula
  desc "Jump to macOS apps and cycle their windows with a hotkey"
  homepage "https://github.com/paulcoding810/win-jump"
  url "https://github.com/paulcoding810/win-jump/releases/download/v0.2.0/winjump-0.2.0-macos.tar.gz"
  sha256 "d8d7194fc71b8124e97d2cff148e008d2dd8da7836a0baff577378e5b802b303"
  license "MIT"

  depends_on :macos

  def install
    bin.install "winjump"
  end

  def caveats
    <<~EOS
      Start the daemon at login:
        winjump install && winjump start

      After 'brew upgrade winjump', restart it:
        winjump stop && winjump start
      Window cycling needs Accessibility; re-grant it after upgrades with
        winjump trust
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/winjump version")
  end
end
