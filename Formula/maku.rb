class Maku < Formula
  desc "Run AI apps, manage skills and connect MCP servers from the terminal"
  homepage "https://maku.ai"
  version "1.32.10"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dist.maku.ai/cli/v1.32.10/inferencesh-cli-v1.32.10-darwin-arm64.tar.gz"
      sha256 "803eaa76c41061824ff8267a1207c42076ee20e2b92b0baed47e8747d9d3699b"
    else
      url "https://dist.maku.ai/cli/v1.32.10/inferencesh-cli-v1.32.10-darwin-amd64.tar.gz"
      sha256 "0f6df95f2fd1d8e301a5f54d32f93401edd09abcdefa464c688758509777082a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dist.maku.ai/cli/v1.32.10/inferencesh-cli-v1.32.10-linux-arm64.tar.gz"
      sha256 "b408f10fa770a07a856356cbe4987fe3a4310dc796f81208ca3f79ee96004611"
    else
      url "https://dist.maku.ai/cli/v1.32.10/inferencesh-cli-v1.32.10-linux-amd64.tar.gz"
      sha256 "5f674e30b95e176b6ad84f35928233cabd7b79f4ca1b38f6ae53d7cce1adc4d4"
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
