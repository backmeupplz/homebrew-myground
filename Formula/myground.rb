class Myground < Formula
  desc "Self-hosting platform — hold your ground"
  homepage "https://github.com/backmeupplz/myground"
  version "0.1.116"
  license "MIT"

  depends_on "docker" => :recommended

  on_macos do
    on_intel do
      url "https://github.com/backmeupplz/myground/releases/download/v0.1.116/myground-x86_64-apple-darwin"
      sha256 "6d1a294f6e6f2f640834265a969330ef577b83d01cb4f112d7c89b8cca65d4de"
    end
    on_arm do
      url "https://github.com/backmeupplz/myground/releases/download/v0.1.116/myground-aarch64-apple-darwin"
      sha256 "a8340614e3b5edbc70b05565f76f9ac45749aa725263b6155c01b127df7cd8ab"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/backmeupplz/myground/releases/download/v0.1.116/myground-x86_64-unknown-linux-gnu"
      sha256 "9c1c650fb7a8df6877727032708f1b533978dd12f6cf4a11da2090bcc24795ae"
    end
    on_arm do
      url "https://github.com/backmeupplz/myground/releases/download/v0.1.116/myground-aarch64-unknown-linux-gnu"
      sha256 "798266c3379506f99a806b91de3a068662e73f8d8369cae4e17208a3e62fba8b"
    end
  end

  def install
    bin.install stable.url.split("/").last => "myground"
  end

  test do
    assert_match "myground", shell_output("#{bin}/myground --help")
  end
end
