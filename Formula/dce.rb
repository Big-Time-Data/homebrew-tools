class Dce < Formula
  desc "Let an LLM query a customer's warehouse and find the context it needs"
  homepage "https://github.com/Big-Time-Data/dce"
  version "0.1.0"

  on_macos do
    on_arm do
      url "https://github.com/Big-Time-Data/homebrew-tools/releases/download/dce-v#{version}/dce_darwin_arm64.tar.gz"
      sha256 "be031d53e42c9a05dc0cfbb24cf97e236fbd4d86c4670e62d4e92b9d5af56738"
    end
    on_intel do
      url "https://github.com/Big-Time-Data/homebrew-tools/releases/download/dce-v#{version}/dce_darwin_amd64.tar.gz"
      sha256 "b2df0efc3b6e45209b69639a6a22c4c437ca4744ab4275ba35ad72064deaf3da"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Big-Time-Data/homebrew-tools/releases/download/dce-v#{version}/dce_linux_arm64.tar.gz"
      sha256 "5fc8948da59749e714ca19ec73954124295f0c8fba40b0af9d8d0ea5e45b66a0"
    end
    on_intel do
      url "https://github.com/Big-Time-Data/homebrew-tools/releases/download/dce-v#{version}/dce_linux_amd64.tar.gz"
      sha256 "c89ab0fbbb940a1e51e03a347eacf5a56dae2953a569af94c58534a47088274f"
    end
  end

  def install
    bin.install "dce"
  end

  test do
    system "#{bin}/dce", "version"
  end
end
