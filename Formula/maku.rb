class Maku < Formula
  desc "Run AI apps, manage skills and connect MCP servers from the terminal"
  homepage "https://maku.ai"
  version "1.31.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dist.maku.ai/cli/v1.31.1/inferencesh-cli-v1.31.1-darwin-arm64.tar.gz"
      sha256 "f1cb071ae1562b2ba005727293560a13d0754387d830fdb4524817fcebe25017"
    else
      url "https://dist.maku.ai/cli/v1.31.1/inferencesh-cli-v1.31.1-darwin-amd64.tar.gz"
      sha256 "efd6cf2cbdd227d9ba4e3c8f2d214fbbc65555e932a9214688a7ad1696c30a3a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dist.maku.ai/cli/v1.31.1/inferencesh-cli-v1.31.1-linux-arm64.tar.gz"
      sha256 "9f19b5438d52f0c1fdc978fb5073415101d2059b4524b80f7ed787b4c883c889"
    else
      url "https://dist.maku.ai/cli/v1.31.1/inferencesh-cli-v1.31.1-linux-amd64.tar.gz"
      sha256 "89eb835d5bcaef7906be9dfaea8f10323733b0b322cb794b0a0e745915990cfc"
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
