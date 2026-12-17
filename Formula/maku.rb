class Maku < Formula
  desc "Run AI apps, manage skills and connect MCP servers from the terminal"
  homepage "https://maku.ai"
  version "1.30.19"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dist.maku.ai/cli/v1.30.19/inferencesh-cli-v1.30.19-darwin-arm64.tar.gz"
      sha256 "80e239fa4b7cf28ebd103aebc9ccc6d2a7acf574eeddcc9360d23f17752ab880"
    else
      url "https://dist.maku.ai/cli/v1.30.19/inferencesh-cli-v1.30.19-darwin-amd64.tar.gz"
      sha256 "b932f435574865113b8c9d99043b13f6bae7feab4868438feecdc0beba7b9ee1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dist.maku.ai/cli/v1.30.19/inferencesh-cli-v1.30.19-linux-arm64.tar.gz"
      sha256 "7a04f843fe9805f244170eda892508ea6dac80b6eb6066d96fdf6010d7b11521"
    else
      url "https://dist.maku.ai/cli/v1.30.19/inferencesh-cli-v1.30.19-linux-amd64.tar.gz"
      sha256 "c39c475eaf054780b015f65d69ef36c1cea3da9d7f5ac9743b022d69a69748d3"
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
