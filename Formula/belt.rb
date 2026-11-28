class Belt < Formula
  desc "CLI for inference.sh — run AI apps, manage skills, connect MCP servers"
  homepage "https://inference.sh"
  version "1.29.22"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dist.inference.sh/cli/v1.29.22/inferencesh-cli-v1.29.22-darwin-arm64.tar.gz"
      sha256 "47f78fdf3f498af54ef9ae6b8c65dc98cef1fd06793b480d6f0bfd95234e994e"
    else
      url "https://dist.inference.sh/cli/v1.29.22/inferencesh-cli-v1.29.22-darwin-amd64.tar.gz"
      sha256 "7abafb58f5d3e0e15bd1d9090e7684afa401893e40f017e004dbd9d00c1e12fb"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dist.inference.sh/cli/v1.29.22/inferencesh-cli-v1.29.22-linux-arm64.tar.gz"
      sha256 "96ba21a6f852837939d2a7dab3f83fe59c98412f405223d151bc282d191caf56"
    else
      url "https://dist.inference.sh/cli/v1.29.22/inferencesh-cli-v1.29.22-linux-amd64.tar.gz"
      sha256 "bd7da5fc897d8f4a63274f9595bf6d71efb01627f4785a28c5d06e91174b561a"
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
