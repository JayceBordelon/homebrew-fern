class Fern < Formula
  desc "Terminal garden for coding agents"
  homepage "https://fern-agent.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/JayceBordelon/fern/releases/download/v1.6.2/fern-darwin-arm64.tar.gz"
      sha256 "bdb7e128c70b53dc4feaf5ef042d2900394432c89aa46d6cfda494ffc2a58dae"
    end
    on_intel do
      url "https://github.com/JayceBordelon/fern/releases/download/v1.6.2/fern-darwin-x64.tar.gz"
      sha256 "5cd5670e2f2c58b07c5a1e26e50876ae85a90dd495e89855285baae65ff633eb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/JayceBordelon/fern/releases/download/v1.6.2/fern-linux-arm64.tar.gz"
      sha256 "42601323c1405b877ca1c760b3b42bea3c2bf953901d3b44439a4a778c948260"
    end
    on_intel do
      url "https://github.com/JayceBordelon/fern/releases/download/v1.6.2/fern-linux-x64.tar.gz"
      sha256 "1435556446ceabf5224bdb377fb5df1ae083302fc7402d670948045544990696"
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
