class Maku < Formula
  desc "Run AI apps, manage skills and connect MCP servers from the terminal"
  homepage "https://maku.ai"
  version "1.32.8"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dist.maku.ai/cli/v1.32.8/inferencesh-cli-v1.32.8-darwin-arm64.tar.gz"
      sha256 "29af172c2aff0f48d4e610bdb6681107f3a8c8b1f5b4c512e88d46eefe2be321"
    else
      url "https://dist.maku.ai/cli/v1.32.8/inferencesh-cli-v1.32.8-darwin-amd64.tar.gz"
      sha256 "7f000175b0dfccdfbedcb8ad33234ad5ae9e716ecff040af51b7906fc6dcb1f8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dist.maku.ai/cli/v1.32.8/inferencesh-cli-v1.32.8-linux-arm64.tar.gz"
      sha256 "60fbfa128348d9326083c58db5da515e8015ad279b85c8be6c250813abd327c7"
    else
      url "https://dist.maku.ai/cli/v1.32.8/inferencesh-cli-v1.32.8-linux-amd64.tar.gz"
      sha256 "602a01fdf3052c4727767cb5dad7bbd456db18db73ac86ba44ef7c3ef0376404"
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
