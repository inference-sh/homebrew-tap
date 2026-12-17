class Belt < Formula
  desc "CLI for inference.sh — run AI apps, manage skills, connect MCP servers"
  homepage "https://inference.sh"
  version "1.30.18"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dist.inference.sh/cli/v1.30.18/inferencesh-cli-v1.30.18-darwin-arm64.tar.gz"
      sha256 "4edbb5e38ceac4f9d335526ccd916093b8a6ed46cc14bd6bd409e8974b4c5f4d"
    else
      url "https://dist.inference.sh/cli/v1.30.18/inferencesh-cli-v1.30.18-darwin-amd64.tar.gz"
      sha256 "6bcb05355b218893c35d496b389d29d6b8bce31407d967a087a7800bb4906849"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dist.inference.sh/cli/v1.30.18/inferencesh-cli-v1.30.18-linux-arm64.tar.gz"
      sha256 "edddd22bcf4eb6c2cc3f52d8ca0d91c62d613d5394dd54e06eebff96d2ab0ea1"
    else
      url "https://dist.inference.sh/cli/v1.30.18/inferencesh-cli-v1.30.18-linux-amd64.tar.gz"
      sha256 "ca629f4f629565a2d2845a36b4634ca78f0a23c2517a2951c247cf72b1ca1d08"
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
