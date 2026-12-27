class Wireseal < Formula
  desc "Zero-dependency CLI for Wireseal AI Gateway (Ed25519 receipts, IDE init, MCP bridge)"
  homepage "https://wireseal.dev"
  url "https://registry.npmjs.org/@wireseal/cli/-/cli-4.3.0.tgz"
  sha256 "50f6c8d3dcf10ec35a3852ce37cb3db675e23375533660c7fb7af746c108b707"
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
