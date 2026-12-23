class Thegram < Formula
  desc "Connect coding agents to Thegram with one API key"
  homepage "https://thegram.one"
  version "0.4.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/thegram-one/thegram-plugin-api/releases/download/cli-v0.4.0/thegram-darwin-arm64.tar.gz"
      sha256 "8f1c317226165c49812bd294da8047806bd5f23b00475530f20c4934594dfbca"
    end
    on_intel do
      url "https://github.com/thegram-one/thegram-plugin-api/releases/download/cli-v0.4.0/thegram-darwin-amd64.tar.gz"
      sha256 "53996f38508a73ecd9e080dfe9e71cf2c4984740cf773c85046de223d58793c3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thegram-one/thegram-plugin-api/releases/download/cli-v0.4.0/thegram-linux-arm64.tar.gz"
      sha256 "97ff5255d088964521f01aaf118218c1a40902f7bc8718c65813ae9a13bca912"
    end
    on_intel do
      url "https://github.com/thegram-one/thegram-plugin-api/releases/download/cli-v0.4.0/thegram-linux-amd64.tar.gz"
      sha256 "39508c95131373c91f203dbb48022257a6e6bfd16b97d43706865de6303703a7"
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
