class Belt < Formula
  desc "CLI for inference.sh — run AI apps, manage skills, connect MCP servers"
  homepage "https://inference.sh"
  version "1.29.26"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dist.inference.sh/cli/v1.29.26/inferencesh-cli-v1.29.26-darwin-arm64.tar.gz"
      sha256 "de1864484f10aab57dc77748eeec3736e436965539a429ff7fff9cb72040fafc"
    else
      url "https://dist.inference.sh/cli/v1.29.26/inferencesh-cli-v1.29.26-darwin-amd64.tar.gz"
      sha256 "0c169ae166968ba4ed7eb380c879270064adab56ca697a864d1d1963ea88cd03"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dist.inference.sh/cli/v1.29.26/inferencesh-cli-v1.29.26-linux-arm64.tar.gz"
      sha256 "7af078362cf8c77bebcf08faba4543e37c38f9efa557a7f35b6714383cf72e0b"
    else
      url "https://dist.inference.sh/cli/v1.29.26/inferencesh-cli-v1.29.26-linux-amd64.tar.gz"
      sha256 "3654482a34e8905d12c8c98582655777b74c094f681ac96e3a31806ac7d9e3a7"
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
