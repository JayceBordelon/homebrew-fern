class Fern < Formula
  desc "Terminal garden for coding agents"
  homepage "https://fern-agent.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/JayceBordelon/fern/releases/download/v1.7.5/fern-darwin-arm64.tar.gz"
      sha256 "f95864f5914bdf78d71b5a9e9a2f9f58bf591dcf72f78733e53b6747e7fbaa8c"
    end
    on_intel do
      url "https://github.com/JayceBordelon/fern/releases/download/v1.7.5/fern-darwin-x64.tar.gz"
      sha256 "c4e269d5543a357f7c9754d8c96b3ddf2763ef3cf97dd9cbd2a2af9e60d14f67"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/JayceBordelon/fern/releases/download/v1.7.5/fern-linux-arm64.tar.gz"
      sha256 "50e69cea5015ab4c14a551947c980904a36c4c60d8547b25fe7a616e321506e0"
    end
    on_intel do
      url "https://github.com/JayceBordelon/fern/releases/download/v1.7.5/fern-linux-x64.tar.gz"
      sha256 "accebd5d4978a6e646165d43b643b51cfbdad174fe0389f11f05d2547b8791d8"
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
