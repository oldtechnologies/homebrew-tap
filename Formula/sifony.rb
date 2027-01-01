class Sifony < Formula
  desc "Manages context for your agents - free, local, zero tokens"
  homepage "https://github.com/oldtechnologies/sifony"
  version "0.2.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/oldtechnologies/sifony/releases/download/v0.2.4/sifony-macos-arm64.tar.gz"
      sha256 "c1fd236d5713c3b28d625b2d9ec73182317085663c85ba7362b28ba98e2d301a"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/oldtechnologies/sifony/releases/download/v0.2.4/sifony-linux-x86_64.tar.gz"
      sha256 "ac5d6ed12291febf68f31dee0a355c44c5c730264b5c1a2c09f4fb72e7a99baa"
    end
  end

  def install
    bin.install "sifony"
  end

  test do
    assert_match "sifony #{version}", shell_output("#{bin}/sifony version")
  end
end
