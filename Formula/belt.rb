class Belt < Formula
  desc "CLI for inference.sh — run AI apps, manage skills, connect MCP servers"
  homepage "https://inference.sh"
  version "1.30.13"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dist.inference.sh/cli/v1.30.13/inferencesh-cli-v1.30.13-darwin-arm64.tar.gz"
      sha256 "a512178b5be538fac7c5411f509f3b71ecc0d8d271e6b67fcd2de4b2155b7a17"
    else
      url "https://dist.inference.sh/cli/v1.30.13/inferencesh-cli-v1.30.13-darwin-amd64.tar.gz"
      sha256 "042ba77b0a98a3903bb68c059b115d6bac182cd97f3d2e09d9dc35717a208104"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dist.inference.sh/cli/v1.30.13/inferencesh-cli-v1.30.13-linux-arm64.tar.gz"
      sha256 "7cb75c6026700d8020a23922f5a114cbba7c71c406dd763893ead5a585d23ed3"
    else
      url "https://dist.inference.sh/cli/v1.30.13/inferencesh-cli-v1.30.13-linux-amd64.tar.gz"
      sha256 "08a4cf62be4f8b80c54566194092d8e6536b20ee34ddec9b0be3aeed9c6184b0"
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
