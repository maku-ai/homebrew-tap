class Maku < Formula
  desc "Run AI apps, manage skills and connect MCP servers from the terminal"
  homepage "https://maku.ai"
  version "1.32.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dist.maku.ai/cli/v1.32.1/inferencesh-cli-v1.32.1-darwin-arm64.tar.gz"
      sha256 "7f6dd456b6789de200dfe01d921f2dc763d8a8e2547364e11aa728cab8f3853c"
    else
      url "https://dist.maku.ai/cli/v1.32.1/inferencesh-cli-v1.32.1-darwin-amd64.tar.gz"
      sha256 "c843e06a987dfefe34f4c7c09ec4da7cb924bedded365784a6e65320ceca9fca"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dist.maku.ai/cli/v1.32.1/inferencesh-cli-v1.32.1-linux-arm64.tar.gz"
      sha256 "5ebba785a943a22196cbd19ee56bef7d641c89eaea5c9c09999d4a6479fe838a"
    else
      url "https://dist.maku.ai/cli/v1.32.1/inferencesh-cli-v1.32.1-linux-amd64.tar.gz"
      sha256 "fc5c7daac599bbbe943b844fc09f573f44446a914e4157980039110964a46272"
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
