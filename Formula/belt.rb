class Belt < Formula
  desc "CLI for inference.sh — run AI apps, manage skills, connect MCP servers"
  homepage "https://inference.sh"
  version "1.30.8"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dist.inference.sh/cli/v1.30.8/inferencesh-cli-v1.30.8-darwin-arm64.tar.gz"
      sha256 "f3df71b4610e452e7a72754a93f5d32eb22b9a1ad09b6f370c50a1965d0ed030"
    else
      url "https://dist.inference.sh/cli/v1.30.8/inferencesh-cli-v1.30.8-darwin-amd64.tar.gz"
      sha256 "35ea4758d01d5d5fae2d22057469c18ad8e9357fa20f195b6262975827e3df00"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dist.inference.sh/cli/v1.30.8/inferencesh-cli-v1.30.8-linux-arm64.tar.gz"
      sha256 "4646cbda117329b2a172c57e7af9adde415b5605979623fa0a3716b42182859f"
    else
      url "https://dist.inference.sh/cli/v1.30.8/inferencesh-cli-v1.30.8-linux-amd64.tar.gz"
      sha256 "24ca79e6db6fb0dcf1b6372713be04bc84354f819d1679bb962b53a1f01d42a1"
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
