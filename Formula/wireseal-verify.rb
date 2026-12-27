class WiresealVerify < Formula
  desc "Offline Ed25519 receipt and C2SP Merkle transparency verifier for Wireseal"
  homepage "https://wireseal.dev"
  url "https://registry.npmjs.org/wireseal-verify/-/wireseal-verify-4.4.0.tgz"
  sha256 "bff18055f65a557e78793f5e46ab000aa58813b2569b6104e325de5696c7ab53"
  license "Apache-2.0"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec/"bin/wireseal-verify"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wireseal-verify --version")
  end
end
