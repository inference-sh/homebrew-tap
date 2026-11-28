class Belt < Formula
  desc "CLI for inference.sh — run AI apps, manage skills, connect MCP servers"
  homepage "https://inference.sh"
  version "1.29.24"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dist.inference.sh/cli/v1.29.24/inferencesh-cli-v1.29.24-darwin-arm64.tar.gz"
      sha256 "d46af63bfd7af8c61207635d156cee9052be92e0260226f41200b3bd087cc2ff"
    else
      url "https://dist.inference.sh/cli/v1.29.24/inferencesh-cli-v1.29.24-darwin-amd64.tar.gz"
      sha256 "4b23d531123dc371981ae0e57016efd3e5148b832e0fb0aaa1f5188ecb6966e1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dist.inference.sh/cli/v1.29.24/inferencesh-cli-v1.29.24-linux-arm64.tar.gz"
      sha256 "cd36677eaae22d37780b5db358797cb796af9dfd54b9f8546aa1e178dc4a0ef8"
    else
      url "https://dist.inference.sh/cli/v1.29.24/inferencesh-cli-v1.29.24-linux-amd64.tar.gz"
      sha256 "023088bc4ff5dc3a5af0e594352aaa880ca32c93666b96c93e36263db819a96a"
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
