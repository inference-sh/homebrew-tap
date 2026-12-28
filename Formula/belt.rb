class Belt < Formula
  desc "CLI for inference.sh — run AI apps, manage skills, connect MCP servers"
  homepage "https://inference.sh"
  version "1.32.7"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dist.inference.sh/cli/v1.32.7/inferencesh-cli-v1.32.7-darwin-arm64.tar.gz"
      sha256 "741c11642fe2ac918cfa1b351aaa558453ea076b600d15dd4e5d8757ea4b39ca"
    else
      url "https://dist.inference.sh/cli/v1.32.7/inferencesh-cli-v1.32.7-darwin-amd64.tar.gz"
      sha256 "0acdc459c8bf463c9672f3cbef70083900a9dae0d4f3cd3cf75edc76af0332d7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dist.inference.sh/cli/v1.32.7/inferencesh-cli-v1.32.7-linux-arm64.tar.gz"
      sha256 "02f610182de7d75ed6b87e82f57bd1fa44ed28957c895ecb898acba28cc911c1"
    else
      url "https://dist.inference.sh/cli/v1.32.7/inferencesh-cli-v1.32.7-linux-amd64.tar.gz"
      sha256 "7291f0d7af9a98ef4c5646bdd81a7b3ce7f1a92deaaeea2fb78c15d09ff324f2"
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
