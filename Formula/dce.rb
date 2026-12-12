class Dce < Formula
  desc "Let an LLM query a customer's warehouse and find the context it needs"
  homepage "https://github.com/Big-Time-Data/dce"
  version "0.1.1"

  on_macos do
    on_arm do
      url "https://github.com/Big-Time-Data/homebrew-tools/releases/download/dce-v#{version}/dce_darwin_arm64.tar.gz"
      sha256 "3463411f0c59dc02b5018759bad91f22852af93716d325c857c579025e92d13e"
    end
    on_intel do
      url "https://github.com/Big-Time-Data/homebrew-tools/releases/download/dce-v#{version}/dce_darwin_amd64.tar.gz"
      sha256 "664e2f3e9544950f4aabc1677e93f3a067e3f4325edf4e2460a392d02e5a648a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Big-Time-Data/homebrew-tools/releases/download/dce-v#{version}/dce_linux_arm64.tar.gz"
      sha256 "ba7b5fd09e0940beced543fbf854c976a3dc3307503e19128bc1ede6c65f00ab"
    end
    on_intel do
      url "https://github.com/Big-Time-Data/homebrew-tools/releases/download/dce-v#{version}/dce_linux_amd64.tar.gz"
      sha256 "36efc1d0f6d1dac9fc2fc105b01f252842557ee2ae3a4df709c16b760b9e044f"
    end
  end

  def install
    bin.install "dce"
  end

  test do
    system "#{bin}/dce", "version"
  end
end
