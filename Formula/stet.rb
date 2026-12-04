class Stet < Formula
  desc "Read-only companion TUI for inspecting an agent's changes"
  homepage "https://github.com/jimmy-guzman/stet"
  version "0.13.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jimmy-guzman/stet/releases/download/stet-v0.13.3/stet-darwin-arm64.tar.gz"
      sha256 "861f121407c2417c4cff46f319c5335ae48bc049575d3adfb52f85ef88e859d6"
    end
    on_intel do
      url "https://github.com/jimmy-guzman/stet/releases/download/stet-v0.13.3/stet-darwin-x64.tar.gz"
      sha256 "aa4b1582f8c70691ec45c7ca1804731769dd93b880ac7a08942f6c398258e441"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jimmy-guzman/stet/releases/download/stet-v0.13.3/stet-linux-arm64.tar.gz"
      sha256 "46419ab84939cae697d78303569eea7d7ecedac07f6a8702472fc05a4260c53e"
    end
    on_intel do
      url "https://github.com/jimmy-guzman/stet/releases/download/stet-v0.13.3/stet-linux-x64.tar.gz"
      sha256 "4f0d2fae9fd1290702b78541bacde9002fc4b090e6195633257700d9020f347c"
    end
  end

  def install
    bin.install "stet"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/stet --version")
  end
end
