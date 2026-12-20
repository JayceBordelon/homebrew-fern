class Fern < Formula
  desc "Terminal garden for coding agents"
  homepage "https://fern-agent.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/JayceBordelon/fern/releases/download/v1.7.1/fern-darwin-arm64.tar.gz"
      sha256 "e0f56b25de390158624dd8ddffb1a7b3a8c65d10bfffaed9178854178e5e41e2"
    end
    on_intel do
      url "https://github.com/JayceBordelon/fern/releases/download/v1.7.1/fern-darwin-x64.tar.gz"
      sha256 "c76999d38cfd2ac54c8a7d773e0d15debd2f47a325e555660448623d2ef22c74"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/JayceBordelon/fern/releases/download/v1.7.1/fern-linux-arm64.tar.gz"
      sha256 "6a1f03ab387c8ea4b7b3f1a9b2f75f1d8dae317864a1999843a6570d2c9602d0"
    end
    on_intel do
      url "https://github.com/JayceBordelon/fern/releases/download/v1.7.1/fern-linux-x64.tar.gz"
      sha256 "283bb8021c6f74e999cb7093d9e50a50d0e4ad845e301fb27493ae033162e801"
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
