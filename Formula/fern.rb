class Fern < Formula
  desc "Terminal garden for coding agents"
  homepage "https://fern-agent.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/JayceBordelon/fern/releases/download/v1.5.0/fern-darwin-arm64.tar.gz"
      sha256 "92ef7b61f06e2db93a75465b69206bbabe9a73670632b4116c32f894b1c31ae6"
    end
    on_intel do
      url "https://github.com/JayceBordelon/fern/releases/download/v1.5.0/fern-darwin-x64.tar.gz"
      sha256 "15e562cd07240bd857398e276f7a95bd3ead76c8d8834bfae64187bb560f323c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/JayceBordelon/fern/releases/download/v1.5.0/fern-linux-arm64.tar.gz"
      sha256 "d055ee28d8630e0f2cd0009e0577ba8aa5454db37210e85ea1a94d7d453bace9"
    end
    on_intel do
      url "https://github.com/JayceBordelon/fern/releases/download/v1.5.0/fern-linux-x64.tar.gz"
      sha256 "8ad9d3fd931233d11cde94d7f16996793d0ef983d8fdce9b5663992b279bb9b7"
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
