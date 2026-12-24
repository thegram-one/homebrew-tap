class Thegram < Formula
  desc "Connect coding agents to Thegram with one API key"
  homepage "https://thegram.one"
  version "0.4.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/thegram-one/thegram-plugin-api/releases/download/cli-v0.4.3/thegram-darwin-arm64.tar.gz"
      sha256 "834b790294cc408331e03833d39e5d4493a6c318d280450c6b121d7767fbbe2e"
    end
    on_intel do
      url "https://github.com/thegram-one/thegram-plugin-api/releases/download/cli-v0.4.3/thegram-darwin-amd64.tar.gz"
      sha256 "47d942a31ecdb808458ef2165cc29c8ccd937f4a49dba18e7eafc3a8cf911549"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thegram-one/thegram-plugin-api/releases/download/cli-v0.4.3/thegram-linux-arm64.tar.gz"
      sha256 "c1662c0aac288068d34913ac1fcc423898402138084f641cdf2674040a064590"
    end
    on_intel do
      url "https://github.com/thegram-one/thegram-plugin-api/releases/download/cli-v0.4.3/thegram-linux-amd64.tar.gz"
      sha256 "a83a554affebfcb7dc1e5e28e94bb5ad0892130223ed441cf2ba772ac3e0b508"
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
