class Thegram < Formula
  desc "Connect coding agents to Thegram with one API key"
  homepage "https://thegram.one"
  version "0.4.4"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/thegram-one/thegram-plugin-api/releases/download/cli-v0.4.4/thegram-darwin-arm64.tar.gz"
      sha256 "12ddc3d407db41c0b4ef9288fce1613919be61c4169d7f0ce0af7b1e1e4e9b3c"
    end
    on_intel do
      url "https://github.com/thegram-one/thegram-plugin-api/releases/download/cli-v0.4.4/thegram-darwin-amd64.tar.gz"
      sha256 "dd0e3beb5e604d4a01b61e7066ab00887a78e59fc0c3603bb63cfe60731f98fd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thegram-one/thegram-plugin-api/releases/download/cli-v0.4.4/thegram-linux-arm64.tar.gz"
      sha256 "23165d1630d33cac4f4520d9a8019b70d21fcf25b22d8e6ec80552175f399110"
    end
    on_intel do
      url "https://github.com/thegram-one/thegram-plugin-api/releases/download/cli-v0.4.4/thegram-linux-amd64.tar.gz"
      sha256 "6342b59756f8264a0103153fb32db6a7fa6ad3cf18067c24542f7209db1e7cdc"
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
