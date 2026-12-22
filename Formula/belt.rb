class Belt < Formula
  desc "CLI for inference.sh — run AI apps, manage skills, connect MCP servers"
  homepage "https://inference.sh"
  version "1.30.22"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dist.inference.sh/cli/v1.30.22/inferencesh-cli-v1.30.22-darwin-arm64.tar.gz"
      sha256 "4212cdfbd40b9aafed213e99ae7959b7100e0607cef3bdcd6f232a11807a4e45"
    else
      url "https://dist.inference.sh/cli/v1.30.22/inferencesh-cli-v1.30.22-darwin-amd64.tar.gz"
      sha256 "cf75e62c5575340c094ff7bce9e2d364ad73fab045a104de8ca06feaad826970"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dist.inference.sh/cli/v1.30.22/inferencesh-cli-v1.30.22-linux-arm64.tar.gz"
      sha256 "e3086638d86f925b5a789d445cbc934f463fc436d73a995562eba49e6d8011e4"
    else
      url "https://dist.inference.sh/cli/v1.30.22/inferencesh-cli-v1.30.22-linux-amd64.tar.gz"
      sha256 "028c4dba7d17b4714c45a59a23915b25775b06772410e651b857f17496d74a73"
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
