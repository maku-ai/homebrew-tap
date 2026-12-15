class Maku < Formula
  desc "Run AI apps, manage skills and connect MCP servers from the terminal"
  homepage "https://maku.ai"
  version "1.30.16"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dist.maku.ai/cli/v1.30.16/inferencesh-cli-v1.30.16-darwin-arm64.tar.gz"
      sha256 "c3646642232e23b2030df14dfbceaafb62df73a7f62f9d51d78d83c3039bbee8"
    else
      url "https://dist.maku.ai/cli/v1.30.16/inferencesh-cli-v1.30.16-darwin-amd64.tar.gz"
      sha256 "75784e4ba90d0f8202bd2bd5ccc50d25607288bdd7d3258a2259c8fc4ab7cf60"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dist.maku.ai/cli/v1.30.16/inferencesh-cli-v1.30.16-linux-arm64.tar.gz"
      sha256 "4290b2a272c65426be82640640b38bcc91e6183d22a919f2b59bb514ccfca703"
    else
      url "https://dist.maku.ai/cli/v1.30.16/inferencesh-cli-v1.30.16-linux-amd64.tar.gz"
      sha256 "8fc7900880ad8f14cfb7094e8afe429c53e8746ea449ba138a071a492005aeb6"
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
