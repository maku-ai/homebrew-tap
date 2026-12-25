class Maku < Formula
  desc "Run AI apps, manage skills and connect MCP servers from the terminal"
  homepage "https://maku.ai"
  version "1.32.4"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dist.maku.ai/cli/v1.32.4/inferencesh-cli-v1.32.4-darwin-arm64.tar.gz"
      sha256 "69a6b12992597ea194adea99c209c784c373adca5afd5e2e81f0c9a83c61d2c1"
    else
      url "https://dist.maku.ai/cli/v1.32.4/inferencesh-cli-v1.32.4-darwin-amd64.tar.gz"
      sha256 "97eac05df6d163c64d9d0022bea39cb0fcfabca449ee6d6948970935a7661514"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dist.maku.ai/cli/v1.32.4/inferencesh-cli-v1.32.4-linux-arm64.tar.gz"
      sha256 "be70fa1d73aba50f98e3ccd88bcf1fbc217d83a7bb5291be0443ce44b2eec62a"
    else
      url "https://dist.maku.ai/cli/v1.32.4/inferencesh-cli-v1.32.4-linux-amd64.tar.gz"
      sha256 "e5f68ca9c5c51dd197a2579ccf503d2e6d1844c16176fe7a83e8729ae51a9b7c"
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
