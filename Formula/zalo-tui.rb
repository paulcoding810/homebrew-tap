class ZaloTui < Formula
  desc "Terminal client for Zalo personal accounts"
  homepage "https://github.com/paulcoding810/zalo-tui"
  url "https://registry.npmjs.org/zalo-tui/-/zalo-tui-0.5.0.tgz"
  sha256 "23b9e8c4eafc17823dbe489a75ed7a630e7bb493ebe47af7fb485632aa94fce7"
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
