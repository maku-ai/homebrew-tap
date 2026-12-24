class Maku < Formula
  desc "Run AI apps, manage skills and connect MCP servers from the terminal"
  homepage "https://maku.ai"
  version "1.32.2"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dist.maku.ai/cli/v1.32.2/inferencesh-cli-v1.32.2-darwin-arm64.tar.gz"
      sha256 "088ee47d7a9679fe2994f870c9a7b966cad839f3dd8c14b27950d1f6855163ba"
    else
      url "https://dist.maku.ai/cli/v1.32.2/inferencesh-cli-v1.32.2-darwin-amd64.tar.gz"
      sha256 "3b0234f346734c766c799a56c3f9d00ca5d9696a7393841385482c1a9527f25f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dist.maku.ai/cli/v1.32.2/inferencesh-cli-v1.32.2-linux-arm64.tar.gz"
      sha256 "e1380687c8c634343fa6546aacc7d352ef1da5a136b72d1a33693a1067cc2637"
    else
      url "https://dist.maku.ai/cli/v1.32.2/inferencesh-cli-v1.32.2-linux-amd64.tar.gz"
      sha256 "532a6c9c0d625cb7b5265b9a50cb20d90cf7b990a7691add82b969329c4fc91d"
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
