# SPDX-License-Identifier: Apache-2.0
class WiresealVerify < Formula
  desc "Verify Wireseal receipts and transparency proofs"
  homepage "https://wireseal.dev"
  url "https://registry.npmjs.org/wireseal-verify/-/wireseal-verify-4.5.0.tgz"
  version "4.5.0"
  sha256 "e2adc3fa77bdd53fb5f219a1dff5dd5cc70fad8732db2fd4f9554e76d8ee154e"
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
