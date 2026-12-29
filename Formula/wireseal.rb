# SPDX-License-Identifier: Apache-2.0
class Wireseal < Formula
  desc "Configure and use the Wireseal AI gateway"
  homepage "https://wireseal.dev"
  url "https://registry.npmjs.org/@wireseal/cli/-/cli-4.6.0.tgz"
  version "4.5.0"
  sha256 "b1a1736ea06031797e60f1cc999d6e7a80dfe793561208b5fb6e967d786e2572"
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
