class Belt < Formula
  desc "CLI for inference.sh — run AI apps, manage skills, connect MCP servers"
  homepage "https://inference.sh"
  version "1.30.7"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dist.inference.sh/cli/v1.30.7/inferencesh-cli-v1.30.7-darwin-arm64.tar.gz"
      sha256 "c42a56e6cd0ebc27fd3a286ca7edaa57545fff8f2de3587201cb90ccb0234300"
    else
      url "https://dist.inference.sh/cli/v1.30.7/inferencesh-cli-v1.30.7-darwin-amd64.tar.gz"
      sha256 "bb0bb25e3663072be9ebcd0556c9b80f20cada8453c7cd12ecf5e2abee4f9562"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dist.inference.sh/cli/v1.30.7/inferencesh-cli-v1.30.7-linux-arm64.tar.gz"
      sha256 "da3a8416be4c830c9434b2b18b55fa090b7eb56e53feb5971345f7667a82d27f"
    else
      url "https://dist.inference.sh/cli/v1.30.7/inferencesh-cli-v1.30.7-linux-amd64.tar.gz"
      sha256 "496528e31a1a294575fbc3fd06d241a39ee7f1edf6a2ae99619b6769541f37cf"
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
