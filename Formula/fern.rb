class Fern < Formula
  desc "Terminal garden for coding agents"
  homepage "https://fern-agent.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/JayceBordelon/fern/releases/download/v1.7.0/fern-darwin-arm64.tar.gz"
      sha256 "e2f1aa8d72be853744cafc871ec715d30ba2bd1ef46b253bd85e709866027565"
    end
    on_intel do
      url "https://github.com/JayceBordelon/fern/releases/download/v1.7.0/fern-darwin-x64.tar.gz"
      sha256 "9f6473527f5bf262a1c9d21985a9cdab0f2af15f9b6d6a5666030d20fddbcbd7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/JayceBordelon/fern/releases/download/v1.7.0/fern-linux-arm64.tar.gz"
      sha256 "cde77a78a0d9bcab2bd0e6edf7d7e70d13e0d24ae644304a9bf34851e23ec041"
    end
    on_intel do
      url "https://github.com/JayceBordelon/fern/releases/download/v1.7.0/fern-linux-x64.tar.gz"
      sha256 "30fdb78ab95e46a00cdac65b41361126a73fbe9717349c59225d65fddf327bf3"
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
