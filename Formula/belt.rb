class Belt < Formula
  desc "CLI for inference.sh — run AI apps, manage skills, connect MCP servers"
  homepage "https://inference.sh"
  version "1.32.5"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dist.inference.sh/cli/v1.32.5/inferencesh-cli-v1.32.5-darwin-arm64.tar.gz"
      sha256 "ec35005e3560f5922c54f181f492a4fd5490d1581a8a063fe89418510a2ebd78"
    else
      url "https://dist.inference.sh/cli/v1.32.5/inferencesh-cli-v1.32.5-darwin-amd64.tar.gz"
      sha256 "7c7b6a6fa3db173d6e2e7513fc15f2ba285647ec9ac6301554e53b921b46f060"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dist.inference.sh/cli/v1.32.5/inferencesh-cli-v1.32.5-linux-arm64.tar.gz"
      sha256 "e4fc78de3c0479d43e2cb45f4312480f6c49b2c9d41d390e0906af69601d6f94"
    else
      url "https://dist.inference.sh/cli/v1.32.5/inferencesh-cli-v1.32.5-linux-amd64.tar.gz"
      sha256 "f593af3a887125541f9eb5b30a6c49bdc6b2a3ff11574c282835c0619c53a18b"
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
