class ZaloTui < Formula
  desc "Terminal client for Zalo personal accounts"
  homepage "https://github.com/paulcoding810/zalo-tui"
  url "https://registry.npmjs.org/zalo-tui/-/zalo-tui-0.4.1.tgz"
  sha256 "14ea8e67d8dbfed1b618378a725012296884b6cade2ffd1c9ad50202f17b1f39"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zalo-tui --version")
  end
end
