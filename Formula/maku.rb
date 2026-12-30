class Maku < Formula
  desc "Run AI apps, manage skills and connect MCP servers from the terminal"
  homepage "https://maku.ai"
  version "1.32.14"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dist.maku.ai/cli/v1.32.14/inferencesh-cli-v1.32.14-darwin-arm64.tar.gz"
      sha256 "e4763051f0abd5b026009ebb35274f221752f6ba51ea45040dc232f1504a6de2"
    else
      url "https://dist.maku.ai/cli/v1.32.14/inferencesh-cli-v1.32.14-darwin-amd64.tar.gz"
      sha256 "e5f237ea7b960a88b54a87fae658ae3be0f9bd1b4c184042f3fdeb969c23da54"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dist.maku.ai/cli/v1.32.14/inferencesh-cli-v1.32.14-linux-arm64.tar.gz"
      sha256 "0b97d88f431d952999ab4dcb42e3b1ccd3ea47866b009d593dd19cdb1f8718dd"
    else
      url "https://dist.maku.ai/cli/v1.32.14/inferencesh-cli-v1.32.14-linux-amd64.tar.gz"
      sha256 "3fadcf4494c6bc8a1f0678eb94896867c5243bf7f0d3cc9446c9689a8fa77564"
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
