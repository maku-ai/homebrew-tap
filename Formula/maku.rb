class Maku < Formula
  desc "Run AI apps, manage skills and connect MCP servers from the terminal"
  homepage "https://maku.ai"
  version "1.30.15"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dist.maku.ai/cli/v1.30.15/inferencesh-cli-v1.30.15-darwin-arm64.tar.gz"
      sha256 "89de7bd61ab57a9af8f6adf688e642b341074a1085635cf52b6001cb6a0a8d08"
    else
      url "https://dist.maku.ai/cli/v1.30.15/inferencesh-cli-v1.30.15-darwin-amd64.tar.gz"
      sha256 "bf32c39d6b535f085532db0c10081a3bb633dc2db45789782ae251c52515b5d4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dist.maku.ai/cli/v1.30.15/inferencesh-cli-v1.30.15-linux-arm64.tar.gz"
      sha256 "46ff1518965903a383198c99d140e8070167b20fc0609ee5587463a81464b062"
    else
      url "https://dist.maku.ai/cli/v1.30.15/inferencesh-cli-v1.30.15-linux-amd64.tar.gz"
      sha256 "4780a42a14f7bd40c5cb552175e29e359bc3b4d106a2e2172e5b2ebf518b73b9"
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
