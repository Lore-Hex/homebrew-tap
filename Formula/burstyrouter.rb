class Burstyrouter < Formula
  desc "Local-first model router for coding agents, on AllRouter's code"
  homepage "https://github.com/Lore-Hex/BurstyRouter"
  version "0.1.0"
  license "Elastic-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Lore-Hex/BurstyRouter/releases/download/v0.1.0/burstyrouter_0.1.0_darwin_arm64.tar.gz"
      sha256 "cf4f64d15638244474ca683e97b3f91499a000b7b6eea79db637f7c0d3dd528b"
    end
    on_intel do
      url "https://github.com/Lore-Hex/BurstyRouter/releases/download/v0.1.0/burstyrouter_0.1.0_darwin_amd64.tar.gz"
      sha256 "b8a257b5ee7b4d2caa7a5ba24ffe816ab8d58276226e0939dac529af92966f8f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Lore-Hex/BurstyRouter/releases/download/v0.1.0/burstyrouter_0.1.0_linux_arm64.tar.gz"
      sha256 "e0c903868e5d9eceed04a999a6d2301d5912681960567e1011a7d0851fe34dda"
    end
    on_intel do
      url "https://github.com/Lore-Hex/BurstyRouter/releases/download/v0.1.0/burstyrouter_0.1.0_linux_amd64.tar.gz"
      sha256 "f124d4a4391963419cddef2b0d58cac736e91c3cc817f95cb57caef74c5f49e1"
    end
  end

  def install
    bin.install "burstyrouter"
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/burstyrouter -version").strip
  end
end
