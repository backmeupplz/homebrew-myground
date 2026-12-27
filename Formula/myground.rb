class Myground < Formula
  desc "Self-hosting platform — hold your ground"
  homepage "https://github.com/backmeupplz/myground"
  version "0.1.120"
  license "MIT"

  depends_on "docker" => :recommended

  on_macos do
    on_intel do
      url "https://github.com/backmeupplz/myground/releases/download/v0.1.120/myground-x86_64-apple-darwin"
      sha256 "9a5abb831a5be0b1e0198313d233e5603305ff942ff62d693777e8bc92dda5e3"
    end
    on_arm do
      url "https://github.com/backmeupplz/myground/releases/download/v0.1.120/myground-aarch64-apple-darwin"
      sha256 "e488a45cb8dc457239450fd72be90304512a67356e241de070a20ed5174755ca"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/backmeupplz/myground/releases/download/v0.1.120/myground-x86_64-unknown-linux-gnu"
      sha256 "f7ffc8d98d2d7339df0bce26b7b3a55d9e0c8d5431cfb83855da9856b8b77fee"
    end
    on_arm do
      url "https://github.com/backmeupplz/myground/releases/download/v0.1.120/myground-aarch64-unknown-linux-gnu"
      sha256 "9a8a6135904aada61869640e3cc370eeb8e997bf1d873768196f82bd79008c70"
    end
  end

  def install
    bin.install stable.url.split("/").last => "myground"
  end

  test do
    assert_match "myground", shell_output("#{bin}/myground --help")
  end
end
