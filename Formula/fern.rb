class Fern < Formula
  desc "Run Claude Code, Codex and Antigravity workers from the terminal"
  homepage "https://fern-agent.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/JayceBordelon/fern/releases/download/v1.0.1/fern-darwin-arm64.tar.gz"
      sha256 "c8ebd5f34d8c540bdfd660e6e4a8b3a31e0357f549fd92a0d0d94251cc4d8eaa"
    end
    on_intel do
      url "https://github.com/JayceBordelon/fern/releases/download/v1.0.1/fern-darwin-x64.tar.gz"
      sha256 "b617d1ce6b12e9156ec224fdb40fd36e286b2fb229612813c044e7d869b42137"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/JayceBordelon/fern/releases/download/v1.0.1/fern-linux-arm64.tar.gz"
      sha256 "fad5c263927dcfa33bc09f7902769a9791e4bc5990d1953b88b52479ce2896de"
    end
    on_intel do
      url "https://github.com/JayceBordelon/fern/releases/download/v1.0.1/fern-linux-x64.tar.gz"
      sha256 "f1f9991b233fa07a0ad83db794a64ad4b6fb6765e3da3a96b1fdd84ede8d5a64"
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
