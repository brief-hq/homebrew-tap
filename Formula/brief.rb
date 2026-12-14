class Brief < Formula
  desc "Brief - Your Product Navigator, in the terminal"
  homepage "https://briefhq.ai"
  url "https://registry.npmjs.org/@briefhq/cli/-/cli-0.1.74.tgz"
  sha256 "f94295394aeabb95791e525ed04bbfe9a2250768b8645b9b740b53d3b0fab79e"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/brief --version")
  end
end
