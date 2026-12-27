class Wireseal < Formula
  desc "Zero-dependency CLI for Wireseal AI Gateway (Ed25519 receipts, IDE init, MCP bridge)"
  homepage "https://wireseal.dev"
  url "https://registry.npmjs.org/@wireseal/cli/-/cli-4.4.0.tgz"
  sha256 "68a48080d504b239c1ea60538044b0a62d6a839987b6e96eafb6961c8f18e853"
  license "Apache-2.0"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec/"bin/wireseal"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wireseal --version")
  end
end
