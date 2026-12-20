class Fern < Formula
  desc "Terminal garden for coding agents"
  homepage "https://fern-agent.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/JayceBordelon/fern/releases/download/v1.7.4/fern-darwin-arm64.tar.gz"
      sha256 "a65284e009582c398d44077ff4db6151220113e3e7bfbe263aec4f3b2d6f5578"
    end
    on_intel do
      url "https://github.com/JayceBordelon/fern/releases/download/v1.7.4/fern-darwin-x64.tar.gz"
      sha256 "2c81c715de3d47bbafe1dea9462b135f6574d55ce0251e85bb3e5691518f86c2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/JayceBordelon/fern/releases/download/v1.7.4/fern-linux-arm64.tar.gz"
      sha256 "08664beb5dfa8ad0ebeb37302375b52be46e1d718dfb24802363b5d8a575b715"
    end
    on_intel do
      url "https://github.com/JayceBordelon/fern/releases/download/v1.7.4/fern-linux-x64.tar.gz"
      sha256 "c299d62f2eac19c05969af811f229f417acb8729e553a51fa1879fddc2f900df"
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
