class Stet < Formula
  desc "Read-only companion TUI for inspecting an agent's changes"
  homepage "https://github.com/jimmy-guzman/stet"
  version "0.13.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jimmy-guzman/stet/releases/download/stet-v0.13.2/stet-darwin-arm64.tar.gz"
      sha256 "a1f21a3ee66975bb88c4d49208ea3a5012e4699e9c3f4fd9101f7f914ef71057"
    end
    on_intel do
      url "https://github.com/jimmy-guzman/stet/releases/download/stet-v0.13.2/stet-darwin-x64.tar.gz"
      sha256 "7c045cf9b23f34c167a5ba8c27ac3ccdd9a87ad8074bc4c3d3c7c670398b725f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jimmy-guzman/stet/releases/download/stet-v0.13.2/stet-linux-arm64.tar.gz"
      sha256 "ae089e750762326d766249e671a80a949b60974d17f61ce9e9af408a1790b3bc"
    end
    on_intel do
      url "https://github.com/jimmy-guzman/stet/releases/download/stet-v0.13.2/stet-linux-x64.tar.gz"
      sha256 "6d7e42b5f568acb615dd0156473ee6e48012d5ab2f300e127d8d7fc8535e2fe2"
    end
  end

  def install
    bin.install "stet"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/stet --version")
  end
end
