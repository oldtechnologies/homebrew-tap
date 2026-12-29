class Sifony < Formula
  desc "One memory for all your AI agents — local CLI and MCP server"
  homepage "https://github.com/oldtechnologies/sifony"
  version "0.2.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/oldtechnologies/sifony/releases/download/v0.2.1/sifony-macos-arm64.tar.gz"
      sha256 "f139a8fef36bfb16962ec11cf9d8bdda58dcb4e4f486de35fa150596b55a9ac3"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/oldtechnologies/sifony/releases/download/v0.2.1/sifony-linux-x86_64.tar.gz"
      sha256 "092b09dfc0eda15dd97ad4a148408fb3be6a5b3c290142fc5d3039cd8dbc9cee"
    end
  end

  def install
    bin.install "sifony"
  end

  test do
    assert_match "sifony #{version}", shell_output("#{bin}/sifony version")
  end
end
