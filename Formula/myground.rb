class Myground < Formula
  desc "Self-hosting platform — hold your ground"
  homepage "https://github.com/backmeupplz/myground"
  version "0.1.119"
  license "MIT"

  depends_on "docker" => :recommended

  on_macos do
    on_intel do
      url "https://github.com/backmeupplz/myground/releases/download/v0.1.119/myground-x86_64-apple-darwin"
      sha256 "d8a92955cfc0225605a236bedc832b8d0d98184b6db094143ec4ae0a2d61c628"
    end
    on_arm do
      url "https://github.com/backmeupplz/myground/releases/download/v0.1.119/myground-aarch64-apple-darwin"
      sha256 "c3a476bd968bea89d9ed4feb93de3504df834aa73f8b1ec651a3c3ce102945f7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/backmeupplz/myground/releases/download/v0.1.119/myground-x86_64-unknown-linux-gnu"
      sha256 "74e2fb7700698c7579393545c937e4419bf1be646474b2de4ad54f1efc7d0654"
    end
    on_arm do
      url "https://github.com/backmeupplz/myground/releases/download/v0.1.119/myground-aarch64-unknown-linux-gnu"
      sha256 "a84f9c10810b27efbf147b8004b7fa31f12765cedaf015fb6bdb9a6dfc155cce"
    end
  end

  def install
    bin.install stable.url.split("/").last => "myground"
  end

  test do
    assert_match "myground", shell_output("#{bin}/myground --help")
  end
end
