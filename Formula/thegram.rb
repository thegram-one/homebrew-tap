class Thegram < Formula
  desc "Connect coding agents to Thegram with one API key"
  homepage "https://thegram.one"
  version "0.4.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/thegram-one/thegram-plugin-api/releases/download/cli-v0.4.2/thegram-darwin-arm64.tar.gz"
      sha256 "dda719ba8a2b1b45cf349179ca463436ae180c79be723032a3a0811ae31c2d0a"
    end
    on_intel do
      url "https://github.com/thegram-one/thegram-plugin-api/releases/download/cli-v0.4.2/thegram-darwin-amd64.tar.gz"
      sha256 "b93249096f6b044943fad1974cc8b97a0e0b99ad6a1edbce4af065e8e04fd137"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thegram-one/thegram-plugin-api/releases/download/cli-v0.4.2/thegram-linux-arm64.tar.gz"
      sha256 "3ccc09f21fc11c5bc33be1102460f9c769269f829915a0d9408d34056a378bea"
    end
    on_intel do
      url "https://github.com/thegram-one/thegram-plugin-api/releases/download/cli-v0.4.2/thegram-linux-amd64.tar.gz"
      sha256 "cc76d980e8a290a5af3a7a88c27c2804483ea78756659e7db0c6636d6f36c509"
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
