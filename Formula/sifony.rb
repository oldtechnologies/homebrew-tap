class Sifony < Formula
  desc "Manages context for your agents - free, local, zero tokens"
  homepage "https://github.com/oldtechnologies/sifony"
  version "0.2.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/oldtechnologies/sifony/releases/download/v0.2.2/sifony-macos-arm64.tar.gz"
      sha256 "309cbbb9954b88f57660fd8fb0257c0767e360270d3421fc58f55b96bfbbe762"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/oldtechnologies/sifony/releases/download/v0.2.2/sifony-linux-x86_64.tar.gz"
      sha256 "611c80e623b12b0ee4700cd24a402183543f90b7e03bfb7132a5883aba8ebabf"
    end
  end

  def install
    bin.install "sifony"
  end

  test do
    assert_match "sifony #{version}", shell_output("#{bin}/sifony version")
  end
end
