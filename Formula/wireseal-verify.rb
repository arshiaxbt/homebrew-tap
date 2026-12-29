# SPDX-License-Identifier: Apache-2.0
class WiresealVerify < Formula
  desc "Verify Wireseal receipts and transparency proofs"
  homepage "https://wireseal.dev"
  url "https://registry.npmjs.org/wireseal-verify/-/wireseal-verify-4.6.0.tgz"
  version "4.5.0"
  sha256 "aaa61ac63f6e0c331587f3d5cf199d86521e2ca3547946e8f602f49e8206cb17"
  license "Apache-2.0"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec/"bin/wireseal-verify"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/wireseal-verify --version").strip
  end
end
