class Sifony < Formula
  desc "One memory for all your AI agents — local CLI and MCP server"
  homepage "https://github.com/oldtechnologies/sifony"
  version "0.1.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/oldtechnologies/sifony/releases/download/v0.1.3/sifony-macos-arm64.tar.gz"
      sha256 "7670360919e182a3026c1b174b0e9af1b9e747f282cc797801ceb7f78ba81952"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/oldtechnologies/sifony/releases/download/v0.1.3/sifony-linux-x86_64.tar.gz"
      sha256 "b537dd5477d564de1d4abf43210ca9d56c9bddbb2e8814a6bf527824471f1c32"
    end
  end

  def install
    bin.install "sifony"
  end

  test do
    assert_match "sifony #{version}", shell_output("#{bin}/sifony version")
  end
end
