class Maku < Formula
  desc "Run AI apps, manage skills and connect MCP servers from the terminal"
  homepage "https://maku.ai"
  version "1.31.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dist.maku.ai/cli/v1.31.0/inferencesh-cli-v1.31.0-darwin-arm64.tar.gz"
      sha256 "28c26ba791a3961b8311edec0db29abbb3c0cc56cbae968bf52cf90e36dc0b1d"
    else
      url "https://dist.maku.ai/cli/v1.31.0/inferencesh-cli-v1.31.0-darwin-amd64.tar.gz"
      sha256 "fb9d303aea05c63c4df3a39cdedea3d0d7313d1bc5273d44e770c561135f4a38"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dist.maku.ai/cli/v1.31.0/inferencesh-cli-v1.31.0-linux-arm64.tar.gz"
      sha256 "6eb9c4a2158e5108097d34dbdc37356d918739e06be4db8b58b2205e43814431"
    else
      url "https://dist.maku.ai/cli/v1.31.0/inferencesh-cli-v1.31.0-linux-amd64.tar.gz"
      sha256 "0baed3dae5ea96fdf7cc7c36f2e9b5a5e129631052ddaab9a0bc1e72ffb67ba2"
    end
  end

  def install
    binary = Dir["inferencesh-cli-*"].first
    bin.install binary => "maku"
    # Skills and agent hooks call the CLI by its other names.
    bin.install_symlink "maku" => "belt"
    bin.install_symlink "maku" => "infsh"
    bin.install_symlink "maku" => "inferencesh"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/maku version --short")
  end
end
