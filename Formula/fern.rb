class Fern < Formula
  desc "Terminal garden for coding agents"
  homepage "https://fern-agent.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/JayceBordelon/fern/releases/download/v1.5.1/fern-darwin-arm64.tar.gz"
      sha256 "22e854914f12dccda88eb5dd9f7c5fd9c30fc6223d3c41dc5eb747b045c0516a"
    end
    on_intel do
      url "https://github.com/JayceBordelon/fern/releases/download/v1.5.1/fern-darwin-x64.tar.gz"
      sha256 "62cc0c70c32c8dcdba7d15e264d84d94af9a02c3d523d139873fdd2c6666fbc8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/JayceBordelon/fern/releases/download/v1.5.1/fern-linux-arm64.tar.gz"
      sha256 "093d670392f8843326b2a60a0debfa6aeec611d0442968a330cb2c9a89d4ab2b"
    end
    on_intel do
      url "https://github.com/JayceBordelon/fern/releases/download/v1.5.1/fern-linux-x64.tar.gz"
      sha256 "75a3903456c88556fa85037f470edca15ddc6ca34b17f40f4461c0e87882cc2a"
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
