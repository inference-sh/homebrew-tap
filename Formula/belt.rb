class Belt < Formula
  desc "CLI for inference.sh — run AI apps, manage skills, connect MCP servers"
  homepage "https://inference.sh"
  version "1.30.2"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dist.inference.sh/cli/v1.30.2/inferencesh-cli-v1.30.2-darwin-arm64.tar.gz"
      sha256 "d052090ae9b4bbb57658b2a005720806668c9f87f07c5e4002f4f60b019f7d9c"
    else
      url "https://dist.inference.sh/cli/v1.30.2/inferencesh-cli-v1.30.2-darwin-amd64.tar.gz"
      sha256 "f7a612f0ac55f42d9dd704fb1256eaab7326776b70e903e0b1ac64e54f77e197"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dist.inference.sh/cli/v1.30.2/inferencesh-cli-v1.30.2-linux-arm64.tar.gz"
      sha256 "1ec40c232df536772c09550938c14a94bd1b73194c22d9ec4463254205330b23"
    else
      url "https://dist.inference.sh/cli/v1.30.2/inferencesh-cli-v1.30.2-linux-amd64.tar.gz"
      sha256 "5f54f15ee504ac567e1809f38c1b2724465b0e1f5f8381723b4a5b67c9df8818"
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
