class Fern < Formula
  desc "Run Claude Code, Codex and Antigravity workers from the terminal"
  homepage "https://fern-agent.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/JayceBordelon/fern/releases/download/v1.0.2/fern-darwin-arm64.tar.gz"
      sha256 "98aaee7062b713c8e1ad2088f47626da482cf9ac062f6265bda64271fe2b8edb"
    end
    on_intel do
      url "https://github.com/JayceBordelon/fern/releases/download/v1.0.2/fern-darwin-x64.tar.gz"
      sha256 "9f19692f24df1b4b020c4fd91f4a934c9ca901147958ab275501e1bb3d91202d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/JayceBordelon/fern/releases/download/v1.0.2/fern-linux-arm64.tar.gz"
      sha256 "429a9955bc3cf076859b292ed1811dd3789120b167b29fe883931125a9f51c4a"
    end
    on_intel do
      url "https://github.com/JayceBordelon/fern/releases/download/v1.0.2/fern-linux-x64.tar.gz"
      sha256 "5dc6bebe2b98d59c4da8455c2546cc945dc54023c42729ae0b8b14f81664f741"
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
