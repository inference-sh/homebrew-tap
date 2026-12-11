class Belt < Formula
  desc "CLI for inference.sh — run AI apps, manage skills, connect MCP servers"
  homepage "https://inference.sh"
  version "1.30.9"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dist.inference.sh/cli/v1.30.9/inferencesh-cli-v1.30.9-darwin-arm64.tar.gz"
      sha256 "b1bdce3f6c670d2563cc9b98a2a853786e7f23c6ccab0e4f0034fb4deb200680"
    else
      url "https://dist.inference.sh/cli/v1.30.9/inferencesh-cli-v1.30.9-darwin-amd64.tar.gz"
      sha256 "0f104c0d8215d5b0b507c8ff2d2d6b42751bc8e8bb288b7c677e15681fe19a99"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dist.inference.sh/cli/v1.30.9/inferencesh-cli-v1.30.9-linux-arm64.tar.gz"
      sha256 "6550409a6537479def5adf3981ee36435d8a3165d641644dc50fe3a481744875"
    else
      url "https://dist.inference.sh/cli/v1.30.9/inferencesh-cli-v1.30.9-linux-amd64.tar.gz"
      sha256 "37bd9903d586587d79358c059f268a410c159d9be5e106fab8e7d27a9f886388"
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
