class Sifony < Formula
  desc "Manages context for your agents - free, local, zero tokens"
  homepage "https://github.com/oldtechnologies/sifony"
  version "0.2.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/oldtechnologies/sifony/releases/download/v0.2.3/sifony-macos-arm64.tar.gz"
      sha256 "cfb0d97cc8bed22c0eb2728a64c7f812e8dfff05ae1f42ae7c8e1be9678c379e"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/oldtechnologies/sifony/releases/download/v0.2.3/sifony-linux-x86_64.tar.gz"
      sha256 "f488fb1415b7cac2ad1a6778804e19aafaa2db587c96a3680af1f502960bcfc4"
    end
  end

  def install
    bin.install "sifony"
  end

  test do
    assert_match "sifony #{version}", shell_output("#{bin}/sifony version")
  end
end
