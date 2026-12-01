class SignalsAT03 < Formula
  desc "Filter banks, wavelets and Toeplitz matrices with a terminal interface"
  homepage "https://github.com/VIA-s-acc/SignalProc"
  version "0.3.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/VIA-s-acc/SignalProc/releases/download/v0.3.0/signals-v0.3.0-macos-arm64.tar.gz"
      sha256 "0bb14eaadbc92f15937ffff873206dcc8076b9c96247104a263e388de843d0b7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/VIA-s-acc/SignalProc/releases/download/v0.3.0/signals-v0.3.0-linux-x86_64.tar.gz"
      sha256 "30ff18763df1c8b232cc5c62689b257b6e7502e14e09d0525dc99a372a9fee12"
    end
  end

  conflicts_with "signals", because: "both install the signals command"

  def install
    bin.install "signals"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/signals --version")
    system bin/"signals", "check"
  end
end
