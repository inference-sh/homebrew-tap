class Belt < Formula
  desc "CLI for inference.sh — run AI apps, manage skills, connect MCP servers"
  homepage "https://inference.sh"
  version "1.29.23"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dist.inference.sh/cli/v1.29.23/inferencesh-cli-v1.29.23-darwin-arm64.tar.gz"
      sha256 "e13dcb45242c04f316cc7f5ed82f6b9d6066f0751a00f312ac877a84a0914332"
    else
      url "https://dist.inference.sh/cli/v1.29.23/inferencesh-cli-v1.29.23-darwin-amd64.tar.gz"
      sha256 "57efed175e528e596d442b6c6f932ae1c1037f9d88ce8c098d6479a7f241e0ae"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dist.inference.sh/cli/v1.29.23/inferencesh-cli-v1.29.23-linux-arm64.tar.gz"
      sha256 "dc15e4c39ac9a3fb58da2965f7e1ad63c39002b0cecbc0a09d1c83943b0bc629"
    else
      url "https://dist.inference.sh/cli/v1.29.23/inferencesh-cli-v1.29.23-linux-amd64.tar.gz"
      sha256 "e988437f8e53f4c1536c5d84e462a65c5224c5b74852ace0ebdd998a148ff683"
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
