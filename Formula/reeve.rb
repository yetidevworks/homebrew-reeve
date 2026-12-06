class Reeve < Formula
  desc "Localhost web dev stack manager: web servers, per-vhost PHP, SSL, DNS"
  homepage "https://github.com/yetidevworks/reeve"
  license "MIT"
  version "1.1.6"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/yetidevworks/reeve/releases/download/v1.1.6/reeve-darwin-aarch64.tar.gz"
      sha256 "6bab844dfcb1a20ca1e739a1bf74cced618b6b6c4bda9f6b189b37855cacb7c1"
    else
      url "https://github.com/yetidevworks/reeve/releases/download/v1.1.6/reeve-darwin-x86_64.tar.gz"
      sha256 "6b7c777548bffe8a666c248992f1e46e091837995c40dead8fe748c2126c77f6"
    end
  end

  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/yetidevworks/reeve/releases/download/v1.1.6/reeve-linux-aarch64.tar.gz"
      sha256 "019f25d8d34a4ecdc8906a12fa45e9bc44dbde0dfc64cd2493bb5ba0240fd7ca"
    else
      url "https://github.com/yetidevworks/reeve/releases/download/v1.1.6/reeve-linux-x86_64.tar.gz"
      sha256 "af5dca0774dbe01f0c5dde1e6faa199c8b4b880526d1aec53d6cd90ed106cc93"
    end
  end

  def install
    bin.install "reeve"
  end

  test do
    assert_match "reeve", shell_output("#{bin}/reeve --version")
  end
end
