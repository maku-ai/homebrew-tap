class Maku < Formula
  desc "Run AI apps, manage skills and connect MCP servers from the terminal"
  homepage "https://maku.ai"
  version "1.30.23"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dist.maku.ai/cli/v1.30.23/inferencesh-cli-v1.30.23-darwin-arm64.tar.gz"
      sha256 "5b9867de812cc314244516010b941fbb47e5c1247a790dd63082435e5871ea68"
    else
      url "https://dist.maku.ai/cli/v1.30.23/inferencesh-cli-v1.30.23-darwin-amd64.tar.gz"
      sha256 "9e66b5e013c66014c27c3c00d8ca1b6eb450fbd6f9d71c58fb0c3d1047319c2c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dist.maku.ai/cli/v1.30.23/inferencesh-cli-v1.30.23-linux-arm64.tar.gz"
      sha256 "f7cb4cdaa513a2e0abd88465b6df1764b4fe86967a88338c63249ff9f98f62fc"
    else
      url "https://dist.maku.ai/cli/v1.30.23/inferencesh-cli-v1.30.23-linux-amd64.tar.gz"
      sha256 "e69a2767ef2dba3fd4c7113b05301edeed83a9dec4276f1a5cfa59734ab1f42c"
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
