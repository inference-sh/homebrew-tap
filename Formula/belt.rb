class Belt < Formula
  desc "CLI for inference.sh — run AI apps, manage skills, connect MCP servers"
  homepage "https://inference.sh"
  version "1.30.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dist.inference.sh/cli/v1.30.0/inferencesh-cli-v1.30.0-darwin-arm64.tar.gz"
      sha256 "4bbdf64b657c811d89bdc5913a6b4ccba04d6e196ac44392b6366756e44948ef"
    else
      url "https://dist.inference.sh/cli/v1.30.0/inferencesh-cli-v1.30.0-darwin-amd64.tar.gz"
      sha256 "c9eadcd09ba624199189a7191d3cb7735d3e284b68f1e034ee99007364312aa4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dist.inference.sh/cli/v1.30.0/inferencesh-cli-v1.30.0-linux-arm64.tar.gz"
      sha256 "eb3cf0b6b616149d1508df653d9bf94d281d68d3c180bb8c316a5055f8f84c87"
    else
      url "https://dist.inference.sh/cli/v1.30.0/inferencesh-cli-v1.30.0-linux-amd64.tar.gz"
      sha256 "fc3706d59e4370dd563ed27fa92858faf778235d0fc3d7145fd509af8117fbc2"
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
