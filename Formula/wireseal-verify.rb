class WiresealVerify < Formula
  desc "Offline Ed25519 receipt and C2SP Merkle transparency verifier for Wireseal"
  homepage "https://wireseal.dev"
  url "https://registry.npmjs.org/wireseal-verify/-/wireseal-verify-4.3.0.tgz"
  sha256 "7eb63eab8d4f095ec211750e1f3177408b110fc0ed035f4542697632a2361884"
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
