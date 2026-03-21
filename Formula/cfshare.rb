class Cfshare < Formula
  desc "Share local files via Cloudflare Tunnel with one command"
  homepage "https://github.com/bunnyf/cfshare"
  version "1.3.0"
  license "GPL-3.0-or-later"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bunnyf/cfshare/releases/download/v1.3.0/cfshare_darwin_arm64.tar.gz"
      sha256 "2cc829eb08ff0e1bb1974eb804040b971bdd170d63fc33c3d36576d2dc902d55"
    else
      url "https://github.com/bunnyf/cfshare/releases/download/v1.3.0/cfshare_darwin_amd64.tar.gz"
      sha256 "77efc20253ae440c0e5a87a292c8834133c32ee95f25f8624e2c7ab3c8e9c490"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/bunnyf/cfshare/releases/download/v1.3.0/cfshare_linux_arm64.tar.gz"
      sha256 "119c94c6102c6ca732f8ee725aafb98ac120a3594adf037364e5c6578668748e"
    else
      url "https://github.com/bunnyf/cfshare/releases/download/v1.3.0/cfshare_linux_amd64.tar.gz"
      sha256 "327d364e016e4be0952daa80c323580ecff318d222d1165058bc0ef993908a0a"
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
