class Belt < Formula
  desc "CLI for inference.sh — run AI apps, manage skills, connect MCP servers"
  homepage "https://inference.sh"
  version "1.29.25"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dist.inference.sh/cli/v1.29.25/inferencesh-cli-v1.29.25-darwin-arm64.tar.gz"
      sha256 "89226bd8465df6ed609dae1660858b2ca00f1ec49fc4772ad1e26101ff88d108"
    else
      url "https://dist.inference.sh/cli/v1.29.25/inferencesh-cli-v1.29.25-darwin-amd64.tar.gz"
      sha256 "d87fe694979f33ab749a9cdf359e77dbb66c17df1afd375ab1ca30de9d3d8d9f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dist.inference.sh/cli/v1.29.25/inferencesh-cli-v1.29.25-linux-arm64.tar.gz"
      sha256 "ad99de78ee66c225e1a4cb004ad28578f2a3fda225608868175be148fcbd2e88"
    else
      url "https://dist.inference.sh/cli/v1.29.25/inferencesh-cli-v1.29.25-linux-amd64.tar.gz"
      sha256 "18da5a163ac4c3619f942fc1477d6c3930114391068aa173f2435851ac2b4139"
    end
  end

  def install
    binary = Dir["inferencesh-cli-*"].first
    bin.install binary => "belt"
    bin.install_symlink "belt" => "infsh"
    bin.install_symlink "belt" => "inferencesh"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/belt version")
  end
end
