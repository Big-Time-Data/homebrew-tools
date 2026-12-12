class Dce < Formula
  desc "Let an LLM query a customer's warehouse and find the context it needs"
  homepage "https://github.com/Big-Time-Data/dce"
  version "0.1.2"

  on_macos do
    on_arm do
      url "https://github.com/Big-Time-Data/homebrew-tools/releases/download/dce-v#{version}/dce_darwin_arm64.tar.gz"
      sha256 "b7b0d52833b30b867e2e1892eb4ee043b6b6d55e099b447870a4f3e37efb7355"
    end
    on_intel do
      url "https://github.com/Big-Time-Data/homebrew-tools/releases/download/dce-v#{version}/dce_darwin_amd64.tar.gz"
      sha256 "a35ca6e0efcd525d311fa87976107440234326b30485a0a39a7ae38e0abd09af"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Big-Time-Data/homebrew-tools/releases/download/dce-v#{version}/dce_linux_arm64.tar.gz"
      sha256 "cb827298948173b538ed6900aa620c7ddf72e510f4c9768c297b8ae07e4f5515"
    end
    on_intel do
      url "https://github.com/Big-Time-Data/homebrew-tools/releases/download/dce-v#{version}/dce_linux_amd64.tar.gz"
      sha256 "945fac2c080da04544480ee2963f7eba632d5fec44102036e139e78694974c38"
    end
  end

  def install
    bin.install "dce"
  end

  test do
    system "#{bin}/dce", "version"
  end
end
