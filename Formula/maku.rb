class Maku < Formula
  desc "Run AI apps, manage skills and connect MCP servers from the terminal"
  homepage "https://maku.ai"
  version "1.30.17"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dist.maku.ai/cli/v1.30.17/inferencesh-cli-v1.30.17-darwin-arm64.tar.gz"
      sha256 "f9d2f1e2e85a33e9a214be5094455d35fcc0fc2deaa79b5795a6702328582b74"
    else
      url "https://dist.maku.ai/cli/v1.30.17/inferencesh-cli-v1.30.17-darwin-amd64.tar.gz"
      sha256 "fc24e2da01692d96babaa70a7cac8bccc848574353c7970a82f2f0edf91e0c9f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dist.maku.ai/cli/v1.30.17/inferencesh-cli-v1.30.17-linux-arm64.tar.gz"
      sha256 "f4fb42f13be11ec6f71c464c45b4d4324a704d6e2a0222ee8460e153b38b96da"
    else
      url "https://dist.maku.ai/cli/v1.30.17/inferencesh-cli-v1.30.17-linux-amd64.tar.gz"
      sha256 "acd355546bd870e64f89eac8ae729afd70b94f6875b9ec4b01086e1b7ebb4a77"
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
