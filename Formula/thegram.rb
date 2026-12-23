class Thegram < Formula
  desc "Connect coding agents to Thegram with one API key"
  homepage "https://thegram.one"
  version "0.4.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/thegram-one/thegram-plugin-api/releases/download/cli-v0.4.1/thegram-darwin-arm64.tar.gz"
      sha256 "b5741a61fe064f8c785b3951dcad7374bee4385134c8d4cd2e8568a45dd84d72"
    end
    on_intel do
      url "https://github.com/thegram-one/thegram-plugin-api/releases/download/cli-v0.4.1/thegram-darwin-amd64.tar.gz"
      sha256 "7f264810f0c0705443a51950b16196654f8cfc89ccadc1890064084595028b8d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thegram-one/thegram-plugin-api/releases/download/cli-v0.4.1/thegram-linux-arm64.tar.gz"
      sha256 "73d2546307b2eea033727073b780251d941b4d4f431812e41aa414a008d9476c"
    end
    on_intel do
      url "https://github.com/thegram-one/thegram-plugin-api/releases/download/cli-v0.4.1/thegram-linux-amd64.tar.gz"
      sha256 "52ed93577655d909452825c1914da779199cea241824e5029b431ea78144e6e5"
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
