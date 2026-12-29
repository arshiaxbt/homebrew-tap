# SPDX-License-Identifier: Apache-2.0
class Wireseal < Formula
  desc "Configure and use the Wireseal AI gateway"
  homepage "https://wireseal.dev"
  url "https://registry.npmjs.org/@wireseal/cli/-/cli-4.5.0.tgz"
  version "4.5.0"
  sha256 "858e075a4c951f450809f634bba875cf91161f3f0f96668e20cd79783aad62da"
  license "Apache-2.0"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec/"bin/wireseal"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/wireseal --version").strip
  end
end
