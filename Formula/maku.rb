class Maku < Formula
  desc "Run AI apps, manage skills and connect MCP servers from the terminal"
  homepage "https://maku.ai"
  version "1.30.20"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dist.maku.ai/cli/v1.30.20/inferencesh-cli-v1.30.20-darwin-arm64.tar.gz"
      sha256 "c1d0122dfc1cf5a29a9629b229d0e634ab6f2134632a75a5d749e2a71f8db3c9"
    else
      url "https://dist.maku.ai/cli/v1.30.20/inferencesh-cli-v1.30.20-darwin-amd64.tar.gz"
      sha256 "1d1093ae95dfd068bd73dc08b7b3fa16138ea8bfaaf4518de5399a4bc6af2b76"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dist.maku.ai/cli/v1.30.20/inferencesh-cli-v1.30.20-linux-arm64.tar.gz"
      sha256 "dc5094556937a9393cd97aaeb1d3e1aaf8ecea74b6fe727bdb3b7885d3b4a508"
    else
      url "https://dist.maku.ai/cli/v1.30.20/inferencesh-cli-v1.30.20-linux-amd64.tar.gz"
      sha256 "50bc9b05331c760ef6b766fcadf9de58c6614067a21aa5de161c7aeee56d4787"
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
