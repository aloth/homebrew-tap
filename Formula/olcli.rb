class Olcli < Formula
  desc "Overleaf CLI with a git remote helper and MCP server"
  homepage "https://github.com/aloth/olcli"
  url "https://registry.npmjs.org/@aloth/olcli/-/olcli-1.0.0.tgz"
  sha256 "990abedc6efa3be1596ff5f178a6452718ded767ea4b945b28c16a9d0ce49a88"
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
