class Maku < Formula
  desc "Run AI apps, manage skills and connect MCP servers from the terminal"
  homepage "https://maku.ai"
  version "1.32.9"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dist.maku.ai/cli/v1.32.9/inferencesh-cli-v1.32.9-darwin-arm64.tar.gz"
      sha256 "c321e08397a6d666062dc1e7eb8eb67b5e701c96621fd1c63878f3e24291cde0"
    else
      url "https://dist.maku.ai/cli/v1.32.9/inferencesh-cli-v1.32.9-darwin-amd64.tar.gz"
      sha256 "a2b45895477617bf3efb01071a1ebfe7bb0ec14b11aeb36a8f8fdd695d42a80e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dist.maku.ai/cli/v1.32.9/inferencesh-cli-v1.32.9-linux-arm64.tar.gz"
      sha256 "84cf3c474b3bdc2314e72dd33f9b4d99aa6bc113b7f23ccc13706f13838d0f11"
    else
      url "https://dist.maku.ai/cli/v1.32.9/inferencesh-cli-v1.32.9-linux-amd64.tar.gz"
      sha256 "de40870e9d6aeb2ce806c39c0ec42c12dd83d6271f7cc8529d72d2b1f11222e2"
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
