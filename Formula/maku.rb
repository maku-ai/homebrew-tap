class Maku < Formula
  desc "Run AI apps, manage skills and connect MCP servers from the terminal"
  homepage "https://maku.ai"
  version "1.32.7"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dist.maku.ai/cli/v1.32.7/inferencesh-cli-v1.32.7-darwin-arm64.tar.gz"
      sha256 "741c11642fe2ac918cfa1b351aaa558453ea076b600d15dd4e5d8757ea4b39ca"
    else
      url "https://dist.maku.ai/cli/v1.32.7/inferencesh-cli-v1.32.7-darwin-amd64.tar.gz"
      sha256 "0acdc459c8bf463c9672f3cbef70083900a9dae0d4f3cd3cf75edc76af0332d7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dist.maku.ai/cli/v1.32.7/inferencesh-cli-v1.32.7-linux-arm64.tar.gz"
      sha256 "02f610182de7d75ed6b87e82f57bd1fa44ed28957c895ecb898acba28cc911c1"
    else
      url "https://dist.maku.ai/cli/v1.32.7/inferencesh-cli-v1.32.7-linux-amd64.tar.gz"
      sha256 "7291f0d7af9a98ef4c5646bdd81a7b3ce7f1a92deaaeea2fb78c15d09ff324f2"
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
