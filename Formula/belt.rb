class Belt < Formula
  desc "CLI for inference.sh — run AI apps, manage skills, connect MCP servers"
  homepage "https://inference.sh"
  version "1.32.12"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dist.inference.sh/cli/v1.32.12/inferencesh-cli-v1.32.12-darwin-arm64.tar.gz"
      sha256 "31cef2018d86231294949b184af388d1f44e79a9025bf5d6099c0335df1211e8"
    else
      url "https://dist.inference.sh/cli/v1.32.12/inferencesh-cli-v1.32.12-darwin-amd64.tar.gz"
      sha256 "bcea7ddb631884e398bc74fcbd659b85dc68df0a56b4ae5574eb3c996b83d95f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dist.inference.sh/cli/v1.32.12/inferencesh-cli-v1.32.12-linux-arm64.tar.gz"
      sha256 "6068c2ddc942bc287ef9c504201b639ee08d1295861f6f076c9b87a9a7416557"
    else
      url "https://dist.inference.sh/cli/v1.32.12/inferencesh-cli-v1.32.12-linux-amd64.tar.gz"
      sha256 "299ae02781b6f2647aa380025f51512e51c8597e21add18ca940bc30aaed819a"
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
