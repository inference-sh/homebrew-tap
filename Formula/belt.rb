class Belt < Formula
  desc "CLI for inference.sh — run AI apps, manage skills, connect MCP servers"
  homepage "https://inference.sh"
  version "1.32.9"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dist.inference.sh/cli/v1.32.9/inferencesh-cli-v1.32.9-darwin-arm64.tar.gz"
      sha256 "c321e08397a6d666062dc1e7eb8eb67b5e701c96621fd1c63878f3e24291cde0"
    else
      url "https://dist.inference.sh/cli/v1.32.9/inferencesh-cli-v1.32.9-darwin-amd64.tar.gz"
      sha256 "a2b45895477617bf3efb01071a1ebfe7bb0ec14b11aeb36a8f8fdd695d42a80e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dist.inference.sh/cli/v1.32.9/inferencesh-cli-v1.32.9-linux-arm64.tar.gz"
      sha256 "84cf3c474b3bdc2314e72dd33f9b4d99aa6bc113b7f23ccc13706f13838d0f11"
    else
      url "https://dist.inference.sh/cli/v1.32.9/inferencesh-cli-v1.32.9-linux-amd64.tar.gz"
      sha256 "de40870e9d6aeb2ce806c39c0ec42c12dd83d6271f7cc8529d72d2b1f11222e2"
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
