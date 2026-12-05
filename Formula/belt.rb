class Belt < Formula
  desc "CLI for inference.sh — run AI apps, manage skills, connect MCP servers"
  homepage "https://inference.sh"
  version "1.30.3"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dist.inference.sh/cli/v1.30.3/inferencesh-cli-v1.30.3-darwin-arm64.tar.gz"
      sha256 "ef05f610890cbc4803356a4825553518d90d5d461eb138795e8895fdbbb4e5ef"
    else
      url "https://dist.inference.sh/cli/v1.30.3/inferencesh-cli-v1.30.3-darwin-amd64.tar.gz"
      sha256 "f50381687bf503d39c1cfe16ff29292922082cf58ec7d7905b7230d1dc02c3c5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dist.inference.sh/cli/v1.30.3/inferencesh-cli-v1.30.3-linux-arm64.tar.gz"
      sha256 "72a1755942e481110ac76eb209b019d8faa1f39db922545c756c80fb302b0a02"
    else
      url "https://dist.inference.sh/cli/v1.30.3/inferencesh-cli-v1.30.3-linux-amd64.tar.gz"
      sha256 "965b9cb97de290a0c49b40fa32cabdeccdaded5bfa0ba74a1950563d7a250066"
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
