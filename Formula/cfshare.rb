class Cfshare < Formula
  desc "Share local files via Cloudflare Tunnel with one command"
  homepage "https://github.com/bunnyf/cfshare"
  version "1.2.1"
  license "GPL-3.0-or-later"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bunnyf/cfshare/releases/download/v1.2.1/cfshare_darwin_arm64.tar.gz"
      sha256 "6519dff3ed15774226f6bb720c6acf55288afcf533ae70a8587075cce250d1c2"
    else
      url "https://github.com/bunnyf/cfshare/releases/download/v1.2.1/cfshare_darwin_amd64.tar.gz"
      sha256 "85672485a6658d3677fe5cdfc51a9a4478fbc38f919b974e71d400cfa5493f19"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/bunnyf/cfshare/releases/download/v1.2.1/cfshare_linux_arm64.tar.gz"
      sha256 "ac5535c3d239aa7e7e0bef81eef9d2f5b05985d453c41bd466f92cb80fb34366"
    else
      url "https://github.com/bunnyf/cfshare/releases/download/v1.2.1/cfshare_linux_amd64.tar.gz"
      sha256 "f4061a86a0b14398a1b0c19a8eaa733f93fdc6c536c3224748f01796d24c8eac"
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
