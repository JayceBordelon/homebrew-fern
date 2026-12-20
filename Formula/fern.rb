class Fern < Formula
  desc "Terminal garden for coding agents"
  homepage "https://fern-agent.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/JayceBordelon/fern/releases/download/v1.7.3/fern-darwin-arm64.tar.gz"
      sha256 "fee564535d2a91cf9352f83195ceb357cfad3b5ec8235219cc9166d03964e327"
    end
    on_intel do
      url "https://github.com/JayceBordelon/fern/releases/download/v1.7.3/fern-darwin-x64.tar.gz"
      sha256 "61851d8efea7d7488e4979926e3e358bcb55685ff027a8936b3ac1a891c673b9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/JayceBordelon/fern/releases/download/v1.7.3/fern-linux-arm64.tar.gz"
      sha256 "92453e197bb9dde6eac0aad6647c89dbbb0e6769d532731c5a6eabddd40a79ec"
    end
    on_intel do
      url "https://github.com/JayceBordelon/fern/releases/download/v1.7.3/fern-linux-x64.tar.gz"
      sha256 "774ff2255d9cdf4b22f5cf08c2d300e8ec8a51e73b98cd605b2776623e95019e"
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
