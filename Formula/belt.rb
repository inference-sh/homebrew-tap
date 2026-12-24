class Belt < Formula
  desc "CLI for inference.sh — run AI apps, manage skills, connect MCP servers"
  homepage "https://inference.sh"
  version "1.32.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dist.inference.sh/cli/v1.32.0/inferencesh-cli-v1.32.0-darwin-arm64.tar.gz"
      sha256 "d6ef00473106c749560c2d3fe1a80a5f01cc9447f9ac4e44fc89377337e32700"
    else
      url "https://dist.inference.sh/cli/v1.32.0/inferencesh-cli-v1.32.0-darwin-amd64.tar.gz"
      sha256 "18aa7211e94bf9ea3b615440b5cf212e28350bbbea02264d6b6a3b406bfd667c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dist.inference.sh/cli/v1.32.0/inferencesh-cli-v1.32.0-linux-arm64.tar.gz"
      sha256 "667336118973d28aba6e9eaa95dab023fde752d4b52bb52e01f37177777171b6"
    else
      url "https://dist.inference.sh/cli/v1.32.0/inferencesh-cli-v1.32.0-linux-amd64.tar.gz"
      sha256 "db1032ac77749f6c09826961891220cb01d998273e9b8d008470cb78167ac503"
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
