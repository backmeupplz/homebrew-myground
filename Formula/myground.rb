class Myground < Formula
  desc "Self-hosting platform — hold your ground"
  homepage "https://github.com/backmeupplz/myground"
  version "0.1.118"
  license "MIT"

  depends_on "docker" => :recommended

  on_macos do
    on_intel do
      url "https://github.com/backmeupplz/myground/releases/download/v0.1.118/myground-x86_64-apple-darwin"
      sha256 "11290dbef085be670ec6557489e6dabf1927cf52ced68e1f4a813981e08876d8"
    end
    on_arm do
      url "https://github.com/backmeupplz/myground/releases/download/v0.1.118/myground-aarch64-apple-darwin"
      sha256 "504e7ce0b05d2f5997eae81bd25d1c39b16e93dba4281880e0f21e2834805f71"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/backmeupplz/myground/releases/download/v0.1.118/myground-x86_64-unknown-linux-gnu"
      sha256 "9768d3d84dc8f720b58bda0fac9081bbc0fd95194c0a159761b5dc85f19f1eec"
    end
    on_arm do
      url "https://github.com/backmeupplz/myground/releases/download/v0.1.118/myground-aarch64-unknown-linux-gnu"
      sha256 "6a5dbd3b3b932f18770075725c4844b01eac4d705cccbaba793fd3218d568882"
    end
  end

  def install
    bin.install stable.url.split("/").last => "myground"
  end

  test do
    assert_match "myground", shell_output("#{bin}/myground --help")
  end
end
