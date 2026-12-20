class Fern < Formula
  desc "Terminal garden for coding agents"
  homepage "https://fern-agent.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/JayceBordelon/fern/releases/download/v1.7.2/fern-darwin-arm64.tar.gz"
      sha256 "ccc267d10262260a22acd0ceb0e892a732f36e6465048ff52ca4446ba41b1b38"
    end
    on_intel do
      url "https://github.com/JayceBordelon/fern/releases/download/v1.7.2/fern-darwin-x64.tar.gz"
      sha256 "d19f26f5c67c32c400b87b5252a933d20afcfcf12be5d145cb2ac3ba243b8967"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/JayceBordelon/fern/releases/download/v1.7.2/fern-linux-arm64.tar.gz"
      sha256 "1db5dff42790e27538c35d84ee881a8929b7e1ce6452d3ccd79b973fd18773b8"
    end
    on_intel do
      url "https://github.com/JayceBordelon/fern/releases/download/v1.7.2/fern-linux-x64.tar.gz"
      sha256 "ee7497b6b14d29986f2dd5f1fb03d12eeddea08cc30a7ec1934c810941da2ac5"
    end
  end

  # The tarball holds only bin/, and Homebrew unpacks into a lone top folder, so fern is at the top here.
  def install
    bin.install "fern"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/fern --version").strip
  end
end
