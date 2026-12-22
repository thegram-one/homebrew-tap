class Thegram < Formula
  desc "Connect coding agents to Thegram with one API key"
  homepage "https://thegram.one"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/thegram-one/thegram-plugin-api/releases/download/cli-v0.2.0/thegram-darwin-arm64.tar.gz"
      sha256 "3f1df346aecbfaf4d51245807f38941834ee109c6c3b5b50c728107685a2a748"
    end
    on_intel do
      url "https://github.com/thegram-one/thegram-plugin-api/releases/download/cli-v0.2.0/thegram-darwin-amd64.tar.gz"
      sha256 "78084fd7d9a3fcc66c5844e83f20cf83299f6ffa312a3eff6cd11c3b8004924e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thegram-one/thegram-plugin-api/releases/download/cli-v0.2.0/thegram-linux-arm64.tar.gz"
      sha256 "4fcd20e05bf954216d96dcfd53994bbbc66406cb7f3bb0b12f3d9a789be2f684"
    end
    on_intel do
      url "https://github.com/thegram-one/thegram-plugin-api/releases/download/cli-v0.2.0/thegram-linux-amd64.tar.gz"
      sha256 "b81b91f75e663b8ca109e830b74de27ca7424e8aa3ca4acff813174c4b03af6a"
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
