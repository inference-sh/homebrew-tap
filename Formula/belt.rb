class Belt < Formula
  desc "CLI for inference.sh — run AI apps, manage skills, connect MCP servers"
  homepage "https://inference.sh"
  version "1.29.27"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dist.inference.sh/cli/v1.29.27/inferencesh-cli-v1.29.27-darwin-arm64.tar.gz"
      sha256 "4b82175959a65e4351d6cc421a9574b655ff733c41f09c01834801e7aaf1cd03"
    else
      url "https://dist.inference.sh/cli/v1.29.27/inferencesh-cli-v1.29.27-darwin-amd64.tar.gz"
      sha256 "d610f7254e469ee4f38e8d7cf1cd6cbb0d1ed82ee57a36e359af766602d58521"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dist.inference.sh/cli/v1.29.27/inferencesh-cli-v1.29.27-linux-arm64.tar.gz"
      sha256 "3dc310c875d03a91b240181252b1bf00d5939f9ec2d9ea4a9b83ae76b7897f38"
    else
      url "https://dist.inference.sh/cli/v1.29.27/inferencesh-cli-v1.29.27-linux-amd64.tar.gz"
      sha256 "cf691543345ca39d54930600a6f7b5c2e86d735ade21419c88f6553e28122805"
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
