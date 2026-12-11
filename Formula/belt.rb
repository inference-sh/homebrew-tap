class Belt < Formula
  desc "CLI for inference.sh — run AI apps, manage skills, connect MCP servers"
  homepage "https://inference.sh"
  version "1.30.12"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dist.inference.sh/cli/v1.30.12/inferencesh-cli-v1.30.12-darwin-arm64.tar.gz"
      sha256 "322c413050174dd74ba0e6f970e909835e792b92daf36a9edd58d9e95961a7c5"
    else
      url "https://dist.inference.sh/cli/v1.30.12/inferencesh-cli-v1.30.12-darwin-amd64.tar.gz"
      sha256 "592ca09a4dee8e28ce4387744485dab86ce284e2eefaf31afa4fe2ddb04b45b5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dist.inference.sh/cli/v1.30.12/inferencesh-cli-v1.30.12-linux-arm64.tar.gz"
      sha256 "45363722d26f5527101d53636fa64eeeed0d4cacc619bc5e466ec0b4761fbf32"
    else
      url "https://dist.inference.sh/cli/v1.30.12/inferencesh-cli-v1.30.12-linux-amd64.tar.gz"
      sha256 "6bdb1561928b976b7ab2b459fac789e2dc518e840e615422c48e2e2d5e910b56"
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
