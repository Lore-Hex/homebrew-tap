class Allrouter < Formula
  desc "Run coding agents on local models, with overflow to the cloud"
  homepage "https://github.com/Lore-Hex/AllRouter"
  version "0.1.0"
  license "Elastic-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Lore-Hex/AllRouter/releases/download/v0.1.0/allrouter_0.1.0_darwin_arm64.tar.gz"
      sha256 "e3985560131e61a52c82993ad15d6dad2e957bfe28ddf21cf1ef68efe243dd68"
    end
    on_intel do
      url "https://github.com/Lore-Hex/AllRouter/releases/download/v0.1.0/allrouter_0.1.0_darwin_amd64.tar.gz"
      sha256 "ca7cf690924e653b70b7dc20e4dccdc96c1b9c232b04c8cca17e253cc8c4a6d7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Lore-Hex/AllRouter/releases/download/v0.1.0/allrouter_0.1.0_linux_arm64.tar.gz"
      sha256 "397a150ad4f3a68953bd13a3d1681329311aa5550f7a32f87c0c4065aa6109c6"
    end
    on_intel do
      url "https://github.com/Lore-Hex/AllRouter/releases/download/v0.1.0/allrouter_0.1.0_linux_amd64.tar.gz"
      sha256 "36743f6adb8706af267ccaea281b94bbaafa838bc3a4b808d2f6d7fd23886ee7"
    end
  end

  def install
    bin.install "allrouter"
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/allrouter -version").strip
  end
end
