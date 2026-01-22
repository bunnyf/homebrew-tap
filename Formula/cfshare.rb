class Cfshare < Formula
  desc "Share local files via Cloudflare Tunnel with one command"
  homepage "https://github.com/bunnyf/cfshare"
  version "1.1.0"
  license "GPL-3.0-or-later"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bunnyf/cfshare/releases/download/v1.1.0/cfshare_darwin_arm64.tar.gz"
      sha256 "e0b9da9c556e7d61d6e2d7ce6d3e85826e439904a55fbe1b897692239223e1f8"
    else
      url "https://github.com/bunnyf/cfshare/releases/download/v1.1.0/cfshare_darwin_amd64.tar.gz"
      sha256 "1dc87b82e547da5691b95ee3c50b9b0ca425dba7749a4bb100fb0e5159bdbf64"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/bunnyf/cfshare/releases/download/v1.1.0/cfshare_linux_arm64.tar.gz"
      sha256 "f8bda1adc40fbf39b7d71390e744e4a32134dbea805f8dd7a1ba8de003ce7b31"
    else
      url "https://github.com/bunnyf/cfshare/releases/download/v1.1.0/cfshare_linux_amd64.tar.gz"
      sha256 "b14dcb3847abe24f5e058517083d70298fa754309a47b6e4bcaebd497bcae853"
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
