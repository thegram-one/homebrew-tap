class Thegram < Formula
  desc "Connect coding agents to Thegram with one API key"
  homepage "https://thegram.one"
  version "0.3.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/thegram-one/thegram-plugin-api/releases/download/cli-v0.3.0/thegram-darwin-arm64.tar.gz"
      sha256 "f95779894ae8e125986c1f6dc7e1ce64c71767b29e8870ba28b8eded4c8c5d65"
    end
    on_intel do
      url "https://github.com/thegram-one/thegram-plugin-api/releases/download/cli-v0.3.0/thegram-darwin-amd64.tar.gz"
      sha256 "8612f2c88d2594b18ddeceadd5030754858a5e31ec057aa8d3d6613c41d76880"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thegram-one/thegram-plugin-api/releases/download/cli-v0.3.0/thegram-linux-arm64.tar.gz"
      sha256 "463ab1c46343ce662312835ef3c3601685a7ae1479acc3924ca294a0d0f2662b"
    end
    on_intel do
      url "https://github.com/thegram-one/thegram-plugin-api/releases/download/cli-v0.3.0/thegram-linux-amd64.tar.gz"
      sha256 "0b06cc29c9408a795cd969967aab9e3cd22ed791147bacab46db8a99de9f8bfc"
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
