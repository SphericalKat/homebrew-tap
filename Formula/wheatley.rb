class Wheatley < Formula
  desc "Persistent personal AI agent with a daemon, a CLI, and a dashboard"
  homepage "https://github.com/SphericalKat/wheatley"
  url "https://github.com/SphericalKat/wheatley/releases/download/v0.7.0/wheatley-ai-cli-0.7.0.tgz"
  sha256 "9852e1bc4013543f37b00bd3481b6becb81ddebf5276b055e4f21ec532c7436c"
  license "ISC"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/wheatley --version").strip
  end
end
