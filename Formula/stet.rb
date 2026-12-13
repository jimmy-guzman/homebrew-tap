class Stet < Formula
  desc "Read-only companion TUI for inspecting an agent's changes"
  homepage "https://github.com/jimmy-guzman/stet"
  version "0.13.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jimmy-guzman/stet/releases/download/stet-v0.13.4/stet-darwin-arm64.tar.gz"
      sha256 "1cad145ce56d725b8b12c595df169a6250bd27b28e474f979a0816706ff47566"
    end
    on_intel do
      url "https://github.com/jimmy-guzman/stet/releases/download/stet-v0.13.4/stet-darwin-x64.tar.gz"
      sha256 "a3ba406a8d2a48aee844e8c360aa5d4f00bc1a9110f61fe5f02b6195254f18e4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jimmy-guzman/stet/releases/download/stet-v0.13.4/stet-linux-arm64.tar.gz"
      sha256 "f706110c0c6e196f3e529a96a517e9f208f9937f85e0176881ea3b0990834973"
    end
    on_intel do
      url "https://github.com/jimmy-guzman/stet/releases/download/stet-v0.13.4/stet-linux-x64.tar.gz"
      sha256 "32686ef25f907d2daa2eb7ea3a627ffb9c185a53ad429e3cadb767bfbc5f496a"
    end
  end

  def install
    bin.install "stet"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/stet --version")
  end
end
