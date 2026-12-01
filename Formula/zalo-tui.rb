class ZaloTui < Formula
  desc "Terminal client for Zalo personal accounts"
  homepage "https://github.com/paulcoding810/zalo-tui"
  url "https://registry.npmjs.org/zalo-tui/-/zalo-tui-0.5.1.tgz"
  sha256 "a19b06104197ccb88dbdcf47c626f26a4f5641c21d08d4874819a2df9edfe97b"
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
