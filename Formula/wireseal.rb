class Wireseal < Formula
  desc "Cryptographically verified free AI gateway CLI (Ed25519 receipts, IDE init, MCP bridge)"
  homepage "https://wireseal.dev"
  url "https://registry.npmjs.org/@wireseal/cli/-/cli-4.0.0.tgz"
  sha256 "1835cbcf0a97f0d4853d7a1a7cd74a45325b3633da04706bdec57ff2b741d901"
  license "Apache-2.0"

  depends_on "node@22"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match "4.0.0", shell_output("#{bin}/wireseal --version")
  end
end
