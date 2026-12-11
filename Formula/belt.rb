class Belt < Formula
  desc "CLI for inference.sh — run AI apps, manage skills, connect MCP servers"
  homepage "https://inference.sh"
  version "1.30.10"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dist.inference.sh/cli/v1.30.10/inferencesh-cli-v1.30.10-darwin-arm64.tar.gz"
      sha256 "3f7bd38322b5a363854ee8fed38222a591b817afaf2104ae8447eddecb809992"
    else
      url "https://dist.inference.sh/cli/v1.30.10/inferencesh-cli-v1.30.10-darwin-amd64.tar.gz"
      sha256 "a27169975de35015c516090da8284a22a82f8a942b21e4f1c6acbf9c9d4c9d0e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dist.inference.sh/cli/v1.30.10/inferencesh-cli-v1.30.10-linux-arm64.tar.gz"
      sha256 "25ecf1712c726caea61cd984865149df5f47ba727f7f23eb5794aafe3a77ef46"
    else
      url "https://dist.inference.sh/cli/v1.30.10/inferencesh-cli-v1.30.10-linux-amd64.tar.gz"
      sha256 "00b86e10e9041bd1a2c5d803bbc3ca33d594cc4238c4c2142f2e24a22bae9759"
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
