class Myground < Formula
  desc "Self-hosting platform — hold your ground"
  homepage "https://github.com/backmeupplz/myground"
  version "0.1.117"
  license "MIT"

  depends_on "docker" => :recommended

  on_macos do
    on_intel do
      url "https://github.com/backmeupplz/myground/releases/download/v0.1.117/myground-x86_64-apple-darwin"
      sha256 "303b024faa6458b89428ff8c808ff653fe94198b27e339dbc93fde7a2f93f849"
    end
    on_arm do
      url "https://github.com/backmeupplz/myground/releases/download/v0.1.117/myground-aarch64-apple-darwin"
      sha256 "7c31a640f68fd58e96c322fe9d18b2acdc2f519fa73646a46298ed60461aed56"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/backmeupplz/myground/releases/download/v0.1.117/myground-x86_64-unknown-linux-gnu"
      sha256 "fe5e8f57059be4761ae095abb300746d7161886ef508d45a202626e0bb484caf"
    end
    on_arm do
      url "https://github.com/backmeupplz/myground/releases/download/v0.1.117/myground-aarch64-unknown-linux-gnu"
      sha256 "4589a5efe85aa146774cd028de9165ba1e9b14768c815c36d3855a8672998f38"
    end
  end

  def install
    bin.install stable.url.split("/").last => "myground"
  end

  test do
    assert_match "myground", shell_output("#{bin}/myground --help")
  end
end
