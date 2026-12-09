class Maku < Formula
  desc "Maku CLI: run AI apps, manage skills, connect MCP servers"
  homepage "https://maku.ai"
  version "1.30.6"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dist.maku.ai/cli/v1.30.6/inferencesh-cli-v1.30.6-darwin-arm64.tar.gz"
      sha256 "1633180f3f1fc68a54e1de14efe5925ad57499e38e9dfe44140f109b1dbc944a"
    else
      url "https://dist.maku.ai/cli/v1.30.6/inferencesh-cli-v1.30.6-darwin-amd64.tar.gz"
      sha256 "603fe2101773ce5093064fac8c21dd88b811368da7431de9307fb0b3f576ef49"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dist.maku.ai/cli/v1.30.6/inferencesh-cli-v1.30.6-linux-arm64.tar.gz"
      sha256 "87b127ae895115af4fa5bbc06be572e419d6ba0334b2fdfc307b4823fe47857a"
    else
      url "https://dist.maku.ai/cli/v1.30.6/inferencesh-cli-v1.30.6-linux-amd64.tar.gz"
      sha256 "950d25ee47544b1dd8bd294fa0b200854d9be294676e48f4f2f96db7a2ae7c22"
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
    assert_match version.to_s, shell_output("#{bin}/maku version")
  end
end
