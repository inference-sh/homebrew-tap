class Belt < Formula
  desc "CLI for inference.sh — run AI apps, manage skills, connect MCP servers"
  homepage "https://inference.sh"
  version "1.32.3"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dist.inference.sh/cli/v1.32.3/inferencesh-cli-v1.32.3-darwin-arm64.tar.gz"
      sha256 "dfead58b59e9d1f18cfa8f1852f4529e81583f24659a8b3cafe108737de88675"
    else
      url "https://dist.inference.sh/cli/v1.32.3/inferencesh-cli-v1.32.3-darwin-amd64.tar.gz"
      sha256 "c7978d5d373c6f00542073ded708973b44dca28888d122f79eeb3f1203170e3f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dist.inference.sh/cli/v1.32.3/inferencesh-cli-v1.32.3-linux-arm64.tar.gz"
      sha256 "8b4cc269d91e3fff476f0feb29f316d109230536c77e8bb72a79ce39efc0bb64"
    else
      url "https://dist.inference.sh/cli/v1.32.3/inferencesh-cli-v1.32.3-linux-amd64.tar.gz"
      sha256 "d27b86548f638e54c7f34d84595a52df8c31b6853135358a5deca5b225e48b70"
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
