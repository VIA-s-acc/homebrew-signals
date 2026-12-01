class SignalsAT05 < Formula
  desc "Filter banks, wavelets and Toeplitz matrices with a terminal interface"
  homepage "https://github.com/VIA-s-acc/SignalProc"
  version "0.5.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/VIA-s-acc/SignalProc/releases/download/v0.5.0/signals-v0.5.0-macos-arm64.tar.gz"
      sha256 "5a9cf275e6e6e8cdd97dfdb553fcdd27b8e53262db40c40bcc252011b05aa046"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/VIA-s-acc/SignalProc/releases/download/v0.5.0/signals-v0.5.0-linux-x86_64.tar.gz"
      sha256 "b11a8c2b689628801e645ba68eb17c2c677eaa3cf6716260f19e7597bf5d05f7"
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
