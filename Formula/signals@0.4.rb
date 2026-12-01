class SignalsAT04 < Formula
  desc "Filter banks, wavelets and Toeplitz matrices with a terminal interface"
  homepage "https://github.com/VIA-s-acc/SignalProc"
  version "0.4.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/VIA-s-acc/SignalProc/releases/download/v0.4.0/signals-v0.4.0-macos-arm64.tar.gz"
      sha256 "f08c5d9ea6cfdc0215a6908f46b69b1eeea905d46761d3ab3802e49d98569020"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/VIA-s-acc/SignalProc/releases/download/v0.4.0/signals-v0.4.0-linux-x86_64.tar.gz"
      sha256 "f5dae7271529e0168ce2430517be75051e060a0b23ce39fa9028b2409c3d54ff"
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
