class Maku < Formula
  desc "Run AI apps, manage skills and connect MCP servers from the terminal"
  homepage "https://maku.ai"
  version "1.32.6"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dist.maku.ai/cli/v1.32.6/inferencesh-cli-v1.32.6-darwin-arm64.tar.gz"
      sha256 "f8dd67564b8b43df9bcdff774f43f54be35b7edfa1f78449c349084b8910965a"
    else
      url "https://dist.maku.ai/cli/v1.32.6/inferencesh-cli-v1.32.6-darwin-amd64.tar.gz"
      sha256 "d3398c73e0bc139e62e8a9698b06ef78bae1b1f4b62df07808fc856a3d9899e0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dist.maku.ai/cli/v1.32.6/inferencesh-cli-v1.32.6-linux-arm64.tar.gz"
      sha256 "e3b12e1ae5e113d663a1e8fbb4709105e96b4e416adb782f8e63c3d125ff46d4"
    else
      url "https://dist.maku.ai/cli/v1.32.6/inferencesh-cli-v1.32.6-linux-amd64.tar.gz"
      sha256 "a2d97184560dac4e8da6bba3174a40a14c996935a220b49c45a8a6c3257e3b14"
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
