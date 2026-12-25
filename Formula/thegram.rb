class Thegram < Formula
  desc "Connect coding agents to Thegram with one API key"
  homepage "https://thegram.one"
  version "0.4.6"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/thegram-one/thegram-plugin-api/releases/download/cli-v0.4.6/thegram-darwin-arm64.tar.gz"
      sha256 "9f3997e28d6d2f1be67a7ac337e28bed6f8a47eede370ad9e62207eb55d6c81c"
    end
    on_intel do
      url "https://github.com/thegram-one/thegram-plugin-api/releases/download/cli-v0.4.6/thegram-darwin-amd64.tar.gz"
      sha256 "a455bce297d1d1fb65c441dc0eac598b0935f0f28edf7d66f3184e53869e26f9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thegram-one/thegram-plugin-api/releases/download/cli-v0.4.6/thegram-linux-arm64.tar.gz"
      sha256 "827307cfc87787f43251777d29841b87bbcd44b1ec7bccb0c703f02f592626b8"
    end
    on_intel do
      url "https://github.com/thegram-one/thegram-plugin-api/releases/download/cli-v0.4.6/thegram-linux-amd64.tar.gz"
      sha256 "2d3fcee61311b8a892c470b3f7576eda31192c2e8e2f83c268f8d95e9979cef0"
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
