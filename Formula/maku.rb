class Maku < Formula
  desc "Run AI apps, manage skills and connect MCP servers from the terminal"
  homepage "https://maku.ai"
  version "1.30.21"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dist.maku.ai/cli/v1.30.21/inferencesh-cli-v1.30.21-darwin-arm64.tar.gz"
      sha256 "21a78b1d762e43601f9e0f266c57f56bd2410f0e57e3d281eb13c830dd79aa1d"
    else
      url "https://dist.maku.ai/cli/v1.30.21/inferencesh-cli-v1.30.21-darwin-amd64.tar.gz"
      sha256 "134ab7c3907783e2c58adb8930eeeccf2a31dfed7e4da52ec20d84bed0acee52"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dist.maku.ai/cli/v1.30.21/inferencesh-cli-v1.30.21-linux-arm64.tar.gz"
      sha256 "dcf5250de08aa06998f92a1a81ae2b709afc027c4e78206ebda0b142bd998348"
    else
      url "https://dist.maku.ai/cli/v1.30.21/inferencesh-cli-v1.30.21-linux-amd64.tar.gz"
      sha256 "12d7c521564ab81828ca50a34a9756cae8049fc74b1efdb6d7d90966623a8fca"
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
