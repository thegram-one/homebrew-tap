class Thegram < Formula
  desc "Connect coding agents to Thegram with one API key"
  homepage "https://thegram.one"
  version "0.4.5"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/thegram-one/thegram-plugin-api/releases/download/cli-v0.4.5/thegram-darwin-arm64.tar.gz"
      sha256 "3a86fb2a8653f1c7e7afaeb6543b2641316b027e1429da818ce39d912803345a"
    end
    on_intel do
      url "https://github.com/thegram-one/thegram-plugin-api/releases/download/cli-v0.4.5/thegram-darwin-amd64.tar.gz"
      sha256 "e139c7f1882a6c47c2b123355696ac92ac5ae8492073b978635078c19d726a20"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thegram-one/thegram-plugin-api/releases/download/cli-v0.4.5/thegram-linux-arm64.tar.gz"
      sha256 "bbac16a951e33d944dde78191c3c0b5198debf0ff884b49f7d1c6fb6577b7907"
    end
    on_intel do
      url "https://github.com/thegram-one/thegram-plugin-api/releases/download/cli-v0.4.5/thegram-linux-amd64.tar.gz"
      sha256 "af0d3128312e2d8673812e79eef01d4f73ef6af184ffb276b7d1a87fc6077dc3"
    end
  end

  def install
    bin.install "thegram"
  end

  def caveats
    <<~TEXT
      Connect your coding agents:
        thegram setup
      Before you uninstall, disconnect them:
        thegram uninstall
    TEXT
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/thegram version").strip
  end
end
