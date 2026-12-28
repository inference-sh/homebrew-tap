class Belt < Formula
  desc "CLI for inference.sh — run AI apps, manage skills, connect MCP servers"
  homepage "https://inference.sh"
  version "1.32.11"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dist.inference.sh/cli/v1.32.11/inferencesh-cli-v1.32.11-darwin-arm64.tar.gz"
      sha256 "37c163262f4348e2885d28f815f9e710cf14b761f7716f72d5a7ff8b590f182f"
    else
      url "https://dist.inference.sh/cli/v1.32.11/inferencesh-cli-v1.32.11-darwin-amd64.tar.gz"
      sha256 "388e4ae4221ebe01411ddea18d5057ccf2e20c206161d91d970342bbb33a3cc9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dist.inference.sh/cli/v1.32.11/inferencesh-cli-v1.32.11-linux-arm64.tar.gz"
      sha256 "71aca5499624c1f4386f9c2bb3316b07be89c11e0c11ea53461f55a7b2835c8a"
    else
      url "https://dist.inference.sh/cli/v1.32.11/inferencesh-cli-v1.32.11-linux-amd64.tar.gz"
      sha256 "d5ea3d0ef9b2250c5d5b4fdf9e0e4205ce9e233c19b5d29e813be140d6c8a785"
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
