# SPDX-License-Identifier: Apache-2.0
class Wireseal < Formula
  desc "Configure and use the Wireseal AI gateway"
  homepage "https://wireseal.dev"
  url "https://registry.npmjs.org/@wireseal/cli/-/cli-4.5.1.tgz"
  version "4.5.0"
  sha256 "8d296b3f802e119d475040b705b970f4f561478b286ac227cc7cef0dad9b2a2d"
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
