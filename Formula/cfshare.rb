class Cfshare < Formula
  desc "Share local files via Cloudflare Tunnel with one command"
  homepage "https://github.com/bunnyf/cfshare"
  version "1.0.0"
  license "GPL-3.0-or-later"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bunnyf/cfshare/releases/download/v1.0.0/cfshare_darwin_arm64.tar.gz"
      sha256 "5149521f6987be7b42b0733b4ff6ba97f118c51855a85fe62282d975ff4262b7"
    else
      url "https://github.com/bunnyf/cfshare/releases/download/v1.0.0/cfshare_darwin_amd64.tar.gz"
      sha256 "640ae6236564d9db43540487f73b5204153e2859c92b0a58b2857505238f77bc"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/bunnyf/cfshare/releases/download/v1.0.0/cfshare_linux_arm64.tar.gz"
      sha256 "9c96b8df84fb82dfb42115c9e8ce38e9e309e3b48f1ce678d3d14a27735e7bcf"
    else
      url "https://github.com/bunnyf/cfshare/releases/download/v1.0.0/cfshare_linux_amd64.tar.gz"
      sha256 "aaa820bdcce3e28ad9fb5b16024ab192786ea5a0ad81f516c6f22b0470d2515b"
    end
  end

  depends_on "cloudflared"

  def install
    if Hardware::CPU.arm?
      if OS.mac?
        bin.install "cfshare_darwin_arm64" => "cfshare"
      else
        bin.install "cfshare_linux_arm64" => "cfshare"
      end
    else
      if OS.mac?
        bin.install "cfshare_darwin_amd64" => "cfshare"
      else
        bin.install "cfshare_linux_amd64" => "cfshare"
      end
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cfshare --version")
  end
end
