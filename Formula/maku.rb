class Maku < Formula
  desc "Run AI apps, manage skills and connect MCP servers from the terminal"
  homepage "https://maku.ai"
  version "1.32.13"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dist.maku.ai/cli/v1.32.13/inferencesh-cli-v1.32.13-darwin-arm64.tar.gz"
      sha256 "84af084e0c241c236c638bc1a4b351281a905d17371a8a4c72fd55c9444dd0c0"
    else
      url "https://dist.maku.ai/cli/v1.32.13/inferencesh-cli-v1.32.13-darwin-amd64.tar.gz"
      sha256 "63e521bedb64901cadc5bf948219a12484244af9f81ffd497d73ac9421aa148b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dist.maku.ai/cli/v1.32.13/inferencesh-cli-v1.32.13-linux-arm64.tar.gz"
      sha256 "48fc49ecb23d708f5389405a1d0e767fd6863820fdd66eac3fc7e831c983d37e"
    else
      url "https://dist.maku.ai/cli/v1.32.13/inferencesh-cli-v1.32.13-linux-amd64.tar.gz"
      sha256 "df7ebee033c957ec5b8c7c606ff9d835878d238623735152f7cd0c716d3be8e9"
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
