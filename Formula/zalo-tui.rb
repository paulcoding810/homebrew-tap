class ZaloTui < Formula
  desc "Terminal client for Zalo personal accounts"
  homepage "https://github.com/paulcoding810/zalo-tui"
  url "https://registry.npmjs.org/zalo-tui/-/zalo-tui-0.3.0.tgz"
  sha256 "a8009b0b65d3804e45079366bdc19f526a451ac6c1bb1bcb439920030941da82"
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
