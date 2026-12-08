class Belt < Formula
  desc "CLI for inference.sh — run AI apps, manage skills, connect MCP servers"
  homepage "https://inference.sh"
  version "1.30.5"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dist.inference.sh/cli/v1.30.5/inferencesh-cli-v1.30.5-darwin-arm64.tar.gz"
      sha256 "39f128cee500adcfe52b5c2fb51452aba82a914fac10ac061a28574295f39de5"
    else
      url "https://dist.inference.sh/cli/v1.30.5/inferencesh-cli-v1.30.5-darwin-amd64.tar.gz"
      sha256 "5564fc5d9144820641eb329fdb06674d1488305e874dc91d4afd9e18c7023de7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dist.inference.sh/cli/v1.30.5/inferencesh-cli-v1.30.5-linux-arm64.tar.gz"
      sha256 "aa0307606fbfe986d8d33b2342ec0148eda24d6f7aef410774c0768c1520069c"
    else
      url "https://dist.inference.sh/cli/v1.30.5/inferencesh-cli-v1.30.5-linux-amd64.tar.gz"
      sha256 "8e66adea0852e67016743738596ca2309f274218375f364108ba68e7c6c3f270"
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
