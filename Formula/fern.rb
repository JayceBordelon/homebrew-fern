class Fern < Formula
  desc "Terminal garden for coding agents"
  homepage "https://fern-agent.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/JayceBordelon/fern/releases/download/v1.8.1/fern-darwin-arm64.tar.gz"
      sha256 "2e503fdd5a617cddb1a6c0780685edc98616e1eaf9599e421e7ccdbdd537bc0b"
    end
    on_intel do
      url "https://github.com/JayceBordelon/fern/releases/download/v1.8.1/fern-darwin-x64.tar.gz"
      sha256 "5795e8ad1e70fc354c69e42dbbf4ae0360b11e88a090c404dd472532b8e07d45"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/JayceBordelon/fern/releases/download/v1.8.1/fern-linux-arm64.tar.gz"
      sha256 "94ee4b79ce290aab9f7c35f32af46434d666a8793ffe52de0f6a87232efa747d"
    end
    on_intel do
      url "https://github.com/JayceBordelon/fern/releases/download/v1.8.1/fern-linux-x64.tar.gz"
      sha256 "0a9912bc393db228113c7df1b0fdf4ae65835b8f348f2a320b8463501c926858"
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
