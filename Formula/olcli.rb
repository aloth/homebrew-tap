class Olcli < Formula
  desc "Overleaf CLI with a git remote helper and MCP server"
  homepage "https://github.com/aloth/olcli"
  url "https://registry.npmjs.org/@aloth/olcli/-/olcli-1.2.0.tgz"
  sha256 "177608f9308b906efacb0863e07398deb7f6c45b3794b63da5c15b4a012d0967"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/olcli --version")
    assert_path_exists bin/"git-remote-overleaf"
  end
end
