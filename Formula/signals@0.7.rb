class SignalsAT07 < Formula
  desc "Filter banks, wavelets and Toeplitz matrices with a terminal interface"
  homepage "https://github.com/VIA-s-acc/SignalProc"
  version "0.7.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/VIA-s-acc/SignalProc/releases/download/v0.7.0/signals-v0.7.0-macos-arm64.tar.gz"
      sha256 "211be2ab3705e63b7669171750a3a53b4fdfc32ac6b44b6a6d57044b1f278add"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/VIA-s-acc/SignalProc/releases/download/v0.7.0/signals-v0.7.0-linux-x86_64.tar.gz"
      sha256 "6933d8e761854c9136b3563e49a2a4e9ec25378141e6ba106659aa479e6f3403"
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
