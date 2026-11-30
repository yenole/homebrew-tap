class Codegraph < Formula
  desc "Pre-indexed code knowledge graph for coding agents"
  homepage "https://github.com/colbymchenry/codegraph"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/colbymchenry/codegraph/releases/download/v1.6.7/codegraph-darwin-arm64.tar.gz"
      sha256 "76ed0835ec605ee7c3542325c33af358e53f75db9280eae1eea6636f62f7542e"
    else
      url "https://github.com/colbymchenry/codegraph/releases/download/v1.6.7/codegraph-darwin-x64.tar.gz"
      sha256 "7948dfea4a74d63bfb68c700091de89dbd372e76c47ba9ce56fecb021afa430e"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/colbymchenry/codegraph/releases/download/v1.6.7/codegraph-linux-arm64.tar.gz"
      sha256 "bc1628a1c1aed58db08976fcbf7f297c9a166b6a112c09ca08c588549c4e4dec"
    elsif Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/colbymchenry/codegraph/releases/download/v1.6.7/codegraph-linux-x64.tar.gz"
      sha256 "55910bef8053997c5ffd0224e87d6543a498f0ad7ac320458fb33df662217a16"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/codegraph"
  end

  test do
    assert_match "1.6.7", shell_output("#{bin}/codegraph --version")
  end
end
