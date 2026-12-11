class Belt < Formula
  desc "CLI for inference.sh — run AI apps, manage skills, connect MCP servers"
  homepage "https://inference.sh"
  version "1.30.14"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dist.inference.sh/cli/v1.30.14/inferencesh-cli-v1.30.14-darwin-arm64.tar.gz"
      sha256 "ebe48799b85867120b9a31f4ae94a587d0ca627a446a22dd3b1b06f38deb4de3"
    else
      url "https://dist.inference.sh/cli/v1.30.14/inferencesh-cli-v1.30.14-darwin-amd64.tar.gz"
      sha256 "9e65fade2a52d40b8b969407ffa2c2a12a2ff2f601f80bc6a9be5a96674abf4e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dist.inference.sh/cli/v1.30.14/inferencesh-cli-v1.30.14-linux-arm64.tar.gz"
      sha256 "ca9e0979818a8f616fa065b022c0b3f2a44e277d9de6f561a8d1787a8e58b0a3"
    else
      url "https://dist.inference.sh/cli/v1.30.14/inferencesh-cli-v1.30.14-linux-amd64.tar.gz"
      sha256 "ac05a6060b943a82dfb6da52f7045ea5251648a37212be62d2ddce214ff52213"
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
