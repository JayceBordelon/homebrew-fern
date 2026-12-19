class Fern < Formula
  desc "Terminal garden for coding agents"
  homepage "https://fern-agent.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/JayceBordelon/fern/releases/download/v1.6.1/fern-darwin-arm64.tar.gz"
      sha256 "16c5e47e608ca8327e4ad06808bc9a0dc0e44c85802b03b293c97811e458f6cd"
    end
    on_intel do
      url "https://github.com/JayceBordelon/fern/releases/download/v1.6.1/fern-darwin-x64.tar.gz"
      sha256 "329719802969d74549a6ef48a198a79d1c910bb43209dd4f562c539c179b2848"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/JayceBordelon/fern/releases/download/v1.6.1/fern-linux-arm64.tar.gz"
      sha256 "f8ca3be950b85b428a10939b4fe90198cba1470c7961781f1c6e3272d5517d03"
    end
    on_intel do
      url "https://github.com/JayceBordelon/fern/releases/download/v1.6.1/fern-linux-x64.tar.gz"
      sha256 "20704e8b440b30741770cd0803d5efedb3ac9aaddd3354e7068621bc8e2301d2"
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
