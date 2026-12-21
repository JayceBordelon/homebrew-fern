class Fern < Formula
  desc "Terminal garden for coding agents"
  homepage "https://fern-agent.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/JayceBordelon/fern/releases/download/v1.0.0/fern-darwin-arm64.tar.gz"
      sha256 "d42961a5147528f732b83992bd088b82621480f71469250befe503008573b346"
    end
    on_intel do
      url "https://github.com/JayceBordelon/fern/releases/download/v1.0.0/fern-darwin-x64.tar.gz"
      sha256 "dfefa30cf472d69cbda08ee9fe707896d7d82ba3c59ef4cbc01cf1f6339bea18"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/JayceBordelon/fern/releases/download/v1.0.0/fern-linux-arm64.tar.gz"
      sha256 "3c7fd43347f38dcbceefc0f657c80cd2f45e753be0ba37d0335fca5dbf0e1ea4"
    end
    on_intel do
      url "https://github.com/JayceBordelon/fern/releases/download/v1.0.0/fern-linux-x64.tar.gz"
      sha256 "abe1109e05a1f8c787e2a8c6582a9a06ae66a2083fb455430f2502abdc5b7df0"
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
