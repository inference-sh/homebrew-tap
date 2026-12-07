class Belt < Formula
  desc "CLI for inference.sh — run AI apps, manage skills, connect MCP servers"
  homepage "https://inference.sh"
  version "1.30.4"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dist.inference.sh/cli/v1.30.4/inferencesh-cli-v1.30.4-darwin-arm64.tar.gz"
      sha256 "5f07be342ec9df9e9c89118501fba56cf656ba37c5695b2ea5a2fe19f3d7fceb"
    else
      url "https://dist.inference.sh/cli/v1.30.4/inferencesh-cli-v1.30.4-darwin-amd64.tar.gz"
      sha256 "a963d9cc22c09c297212032e71d1e1ed7157751e5f4e76be18e7cecd0f7fe26d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dist.inference.sh/cli/v1.30.4/inferencesh-cli-v1.30.4-linux-arm64.tar.gz"
      sha256 "5f9d7c7fbe2acf734a2f07175d57f17a9d397b7302a80e887b07f7142fc3baa4"
    else
      url "https://dist.inference.sh/cli/v1.30.4/inferencesh-cli-v1.30.4-linux-amd64.tar.gz"
      sha256 "2e1c7d296db813b0b5bcc98f66f332e4af49f336e54834c9ef8be92ab7fd73e2"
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
