class Sifony < Formula
  desc "One memory for all your AI agents — local CLI and MCP server"
  homepage "https://github.com/oldtechnologies/sifony"
  version "0.1.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/oldtechnologies/sifony/releases/download/v0.1.2/sifony-macos-arm64.tar.gz"
      sha256 "b11e596d0577cb1203894f80ed89bcfbbbf6fd19c111c2e1555f8317c4b3066e"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/oldtechnologies/sifony/releases/download/v0.1.2/sifony-linux-x86_64.tar.gz"
      sha256 "44bbfea3b5d489f63663db08493ded8003254d4239f136bfe6ec0653f0d25755"
    end
  end

  def install
    bin.install "sifony"
  end

  test do
    assert_match "sifony #{version}", shell_output("#{bin}/sifony version")
  end
end
