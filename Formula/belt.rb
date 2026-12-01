class Belt < Formula
  desc "CLI for inference.sh — run AI apps, manage skills, connect MCP servers"
  homepage "https://inference.sh"
  version "1.30.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dist.inference.sh/cli/v1.30.1/inferencesh-cli-v1.30.1-darwin-arm64.tar.gz"
      sha256 "4793a39ee0645b3c83e433a6b9dab26dd76d32490c3fe928cfd6ca1aa2be57b3"
    else
      url "https://dist.inference.sh/cli/v1.30.1/inferencesh-cli-v1.30.1-darwin-amd64.tar.gz"
      sha256 "104fd4a3c24c2bdd0e0aecaca3c41bf342790b5013742eda123dd194dff138bb"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dist.inference.sh/cli/v1.30.1/inferencesh-cli-v1.30.1-linux-arm64.tar.gz"
      sha256 "1ebe45447b02a924dbe848e90ca04f73fe33619f7481a7c22da42d6141988794"
    else
      url "https://dist.inference.sh/cli/v1.30.1/inferencesh-cli-v1.30.1-linux-amd64.tar.gz"
      sha256 "491027ce2f7fa5ecf36d92ee0960b6aeff71df356116c17926f6402d76d1dbb0"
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
