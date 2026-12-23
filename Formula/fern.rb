class Fern < Formula
  desc "Run Claude Code, Codex and Antigravity workers from the terminal"
  homepage "https://fern-agent.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/JayceBordelon/fern/releases/download/v1.1.0/fern-darwin-arm64.tar.gz"
      sha256 "fa81f61863cf089f12da36730236ba5a684b0afd947cf3c78eacffc43e5d1f59"
    end
    on_intel do
      url "https://github.com/JayceBordelon/fern/releases/download/v1.1.0/fern-darwin-x64.tar.gz"
      sha256 "ada4e06976bf07372eeafcc89b4e9529df73e64f04e1e180fe52a7bdb77c1da2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/JayceBordelon/fern/releases/download/v1.1.0/fern-linux-arm64.tar.gz"
      sha256 "fc49b31a3e9011d3c8d08db74093d20313884bc6e1500df3a73b83808dae0ed8"
    end
    on_intel do
      url "https://github.com/JayceBordelon/fern/releases/download/v1.1.0/fern-linux-x64.tar.gz"
      sha256 "c9fc4793da13021b11232d56a13cee6f028e9c6ad1447b47d30a3eba81edb956"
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
