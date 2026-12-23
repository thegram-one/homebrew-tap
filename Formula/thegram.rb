class Thegram < Formula
  desc "Connect coding agents to Thegram with one API key"
  homepage "https://thegram.one"
  version "0.3.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/thegram-one/thegram-plugin-api/releases/download/cli-v0.3.1/thegram-darwin-arm64.tar.gz"
      sha256 "24d6a7077b1f56ee9f2bcd9b80533990e540d4d5d0ac5bccd8832ba3820d8fdf"
    end
    on_intel do
      url "https://github.com/thegram-one/thegram-plugin-api/releases/download/cli-v0.3.1/thegram-darwin-amd64.tar.gz"
      sha256 "8c0fd1c17aac5328c9f8be3aa46375f00d3b10241645aeb95d8fae85aa4f023c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thegram-one/thegram-plugin-api/releases/download/cli-v0.3.1/thegram-linux-arm64.tar.gz"
      sha256 "44a8d81d0dc5da3536feea3a64ddf5ad6f301f3299cf79148c3429a3a6b04e30"
    end
    on_intel do
      url "https://github.com/thegram-one/thegram-plugin-api/releases/download/cli-v0.3.1/thegram-linux-amd64.tar.gz"
      sha256 "6734fe4d33e8cfe18ef6d71ac7d1f579f0008095993f22f51789b63798d6ebd6"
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
