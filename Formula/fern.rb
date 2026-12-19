class Fern < Formula
  desc "Terminal garden for coding agents"
  homepage "https://fern-agent.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/JayceBordelon/fern/releases/download/v1.6.0/fern-darwin-arm64.tar.gz"
      sha256 "c4fefd4c768c406015be4039dff5f4bcf031d45adaed0e0f8cadd2c823bf9a83"
    end
    on_intel do
      url "https://github.com/JayceBordelon/fern/releases/download/v1.6.0/fern-darwin-x64.tar.gz"
      sha256 "8fecd7ab418bb794938e246c772dcb8b94aecc83282b34f3cbc257db448564d0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/JayceBordelon/fern/releases/download/v1.6.0/fern-linux-arm64.tar.gz"
      sha256 "0190dc3e44d99f6eecf138e62c48c285e14d5b22323345a11e2bb60505e4ee40"
    end
    on_intel do
      url "https://github.com/JayceBordelon/fern/releases/download/v1.6.0/fern-linux-x64.tar.gz"
      sha256 "2d77282c1fb59e5597766be05b40251b5d3b05afe8f08e7d1a64b1a2ade12de8"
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
