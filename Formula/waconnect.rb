class Waconnect < Formula
  desc "Local WhatsApp MCP server for AI agents"
  homepage "https://github.com/airalabs-hq/waconnect"
  version "2.0.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/airalabs-hq/waconnect/releases/download/v#{version}/waconnect_darwin_arm64.tar.gz"
      sha256 "f73a04c072893195bd9f86bbecad8191543cc00bdbb6110d60a36f5376fa8cba"
    end
    on_intel do
      url "https://github.com/airalabs-hq/waconnect/releases/download/v#{version}/waconnect_darwin_amd64.tar.gz"
      sha256 "eb9f18646bba71214441c14772d0790e71897089729ebdf30311d3f122c49e98"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/airalabs-hq/waconnect/releases/download/v#{version}/waconnect_linux_arm64.tar.gz"
      sha256 "2afd4374711415017dfdb394f09819b8b0da94cedc177237e2bcc097bb460e43"
    end
    on_intel do
      url "https://github.com/airalabs-hq/waconnect/releases/download/v#{version}/waconnect_linux_amd64.tar.gz"
      sha256 "bffdc84a6825093379168a024555f29be573b31bb2689b994d7a5fa49a159466"
    end
  end

  def install
    bin.install "waconnect"
  end

  def caveats
    <<~EOS
      Connect your installed local AI agents automatically:
        waconnect connect --agent auto

      Then pair WhatsApp inside chat with `wa_pair` or run:
        waconnect pair

      Upgrading? Restart direct-HTTP clients cleanly (preserves your WhatsApp session):
        waconnect restart --all
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/waconnect version")
  end
end
