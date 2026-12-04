class Reeve < Formula
  desc "Localhost web dev stack manager: web servers, per-vhost PHP, SSL, DNS"
  homepage "https://github.com/yetidevworks/reeve"
  license "MIT"
  version "1.1.5"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/yetidevworks/reeve/releases/download/v1.1.5/reeve-darwin-aarch64.tar.gz"
      sha256 "3da25358b40786feca7019d5a99a129ff58a071f8b78b60cdeeb3089cbaf4633"
    else
      url "https://github.com/yetidevworks/reeve/releases/download/v1.1.5/reeve-darwin-x86_64.tar.gz"
      sha256 "1208713ff4d4f6fc264aeb09b8dc2cb8e560ee211aeb90c03b70ba30e235c13e"
    end
  end

  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/yetidevworks/reeve/releases/download/v1.1.5/reeve-linux-aarch64.tar.gz"
      sha256 "ee7bcfb31be281f565ab744e1b7b772074d12d039d59e6966c0bb7b356bd0c86"
    else
      url "https://github.com/yetidevworks/reeve/releases/download/v1.1.5/reeve-linux-x86_64.tar.gz"
      sha256 "88f66dff39900958c521b8cc80baea55f494f13a02f891d69ee75d7481312809"
    end
  end

  def install
    bin.install "reeve"
  end

  test do
    assert_match "reeve", shell_output("#{bin}/reeve --version")
  end
end
