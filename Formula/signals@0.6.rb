class SignalsAT06 < Formula
  desc "Filter banks, wavelets and Toeplitz matrices with a terminal interface"
  homepage "https://github.com/VIA-s-acc/SignalProc"
  version "0.6.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/VIA-s-acc/SignalProc/releases/download/v0.6.0/signals-v0.6.0-macos-arm64.tar.gz"
      sha256 "3766480cdb9bdb7023842efc2abfab09cc935752531cc60c61253754c3e67cc9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/VIA-s-acc/SignalProc/releases/download/v0.6.0/signals-v0.6.0-linux-x86_64.tar.gz"
      sha256 "08a34790a849be961bddda91a0a5a910c9cb6c4f6af49fde693720439cefbcc9"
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
