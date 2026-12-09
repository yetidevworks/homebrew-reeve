class Reeve < Formula
  desc "Localhost web dev stack manager: web servers, per-vhost PHP, SSL, DNS"
  homepage "https://github.com/yetidevworks/reeve"
  license "MIT"
  version "1.2.0"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/yetidevworks/reeve/releases/download/v1.2.0/reeve-darwin-aarch64.tar.gz"
      sha256 "61597aac66ba7b1d070d2ee28b316cc82dd342d7f92cbb77f0855556aaccdac7"
    else
      url "https://github.com/yetidevworks/reeve/releases/download/v1.2.0/reeve-darwin-x86_64.tar.gz"
      sha256 "44782277c8b68f0e32986928ff26f88af1390ef7b67b52b14e4db6baaf5a849b"
    end
  end

  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/yetidevworks/reeve/releases/download/v1.2.0/reeve-linux-aarch64.tar.gz"
      sha256 "688434a5bb63da8c241e28f3e2d60e3ec5511465bd7f61438ad6edc3c5eab29d"
    else
      url "https://github.com/yetidevworks/reeve/releases/download/v1.2.0/reeve-linux-x86_64.tar.gz"
      sha256 "7ce8d936b605772bd030b67c6730df7696878c9e47ed18812039574c7b6c34e8"
    end
  end

  def install
    bin.install "reeve"
  end

  test do
    assert_match "reeve", shell_output("#{bin}/reeve --version")
  end
end
