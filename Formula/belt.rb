class Belt < Formula
  desc "CLI for inference.sh — run AI apps, manage skills, connect MCP servers"
  homepage "https://inference.sh"
  version "1.30.11"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dist.inference.sh/cli/v1.30.11/inferencesh-cli-v1.30.11-darwin-arm64.tar.gz"
      sha256 "8ee801834079ef90e3d72d2ad9559c05a877567b04cc7e85494c9cd750218500"
    else
      url "https://dist.inference.sh/cli/v1.30.11/inferencesh-cli-v1.30.11-darwin-amd64.tar.gz"
      sha256 "5f972a6775fd8172594ec420eb5118cabc2dc4ab96aa9e8dd9f29ab64a0f71f9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dist.inference.sh/cli/v1.30.11/inferencesh-cli-v1.30.11-linux-arm64.tar.gz"
      sha256 "e9f6227ec05ef2a1a5662d48cea8236631317f3bc339aca491078c34c67ac8be"
    else
      url "https://dist.inference.sh/cli/v1.30.11/inferencesh-cli-v1.30.11-linux-amd64.tar.gz"
      sha256 "f425b3144e5135c4ab00a74fb663a0b276bb56873fda35385800e69470420405"
    end
  end

  def install
    binary = Dir["inferencesh-cli-*"].first
    bin.install binary => "belt"
    bin.install_symlink "belt" => "maku"
    bin.install_symlink "belt" => "infsh"
    bin.install_symlink "belt" => "inferencesh"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/belt version")
  end
end
