# SPDX-License-Identifier: Apache-2.0
class WiresealVerify < Formula
  desc "Verify Wireseal receipts and transparency proofs"
  homepage "https://wireseal.dev"
  url "https://registry.npmjs.org/wireseal-verify/-/wireseal-verify-4.5.1.tgz"
  version "4.5.0"
  sha256 "585b19bf1daf30ce5de6add3567098f04595c4ef89928dbeb4f3cedd4a9a18df"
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
