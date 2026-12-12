class Dce < Formula
  desc "Let an LLM query a customer's warehouse and find the context it needs"
  homepage "https://github.com/Big-Time-Data/dce"
  version "0.1.3"

  on_macos do
    on_arm do
      url "https://github.com/Big-Time-Data/homebrew-tools/releases/download/dce-v#{version}/dce_darwin_arm64.tar.gz"
      sha256 "58266ca4865cfa6c886abefb45ab5622312f990c6f74152ff6093c3c57d0cf7e"
    end
    on_intel do
      url "https://github.com/Big-Time-Data/homebrew-tools/releases/download/dce-v#{version}/dce_darwin_amd64.tar.gz"
      sha256 "32f10aae15e23d71df5fa2ee7ff1f4caf866883f466552a2b04a1a3a74abe9a7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Big-Time-Data/homebrew-tools/releases/download/dce-v#{version}/dce_linux_arm64.tar.gz"
      sha256 "957510075533b6224148c1736ae9e28e7a42059db79996c1da77bb73d4c182a4"
    end
    on_intel do
      url "https://github.com/Big-Time-Data/homebrew-tools/releases/download/dce-v#{version}/dce_linux_amd64.tar.gz"
      sha256 "f5edab033ae2f443fe2f7250e17dad39bb92546539897dce4b3caf80deccc8c5"
    end
  end

  def install
    bin.install "dce"
  end

  test do
    system "#{bin}/dce", "version"
  end
end
