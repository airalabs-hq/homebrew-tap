class Waconnect < Formula
  desc "Local WhatsApp MCP server for AI agents"
  homepage "https://github.com/airalabs-hq/waconnect"
  version "2.0.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/airalabs-hq/waconnect/releases/download/v#{version}/waconnect_darwin_arm64.tar.gz"
      sha256 "9228815cba454e76352422771279c2e89d8dab29df29e3022ec43599a357de6a"
    end
    on_intel do
      url "https://github.com/airalabs-hq/waconnect/releases/download/v#{version}/waconnect_darwin_amd64.tar.gz"
      sha256 "a29a81b2b4c3387312b0a9fc8cae3f49198031d10af1de19c5ea81467599f611"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/airalabs-hq/waconnect/releases/download/v#{version}/waconnect_linux_arm64.tar.gz"
      sha256 "21e5deb37178c830f3a82d95dc81416cc489c0e846454b93a9db58d00fa4db48"
    end
    on_intel do
      url "https://github.com/airalabs-hq/waconnect/releases/download/v#{version}/waconnect_linux_amd64.tar.gz"
      sha256 "8d283dc4f26ae7035b6fc9ef8eab570afba21aa7a53872c9d67e1691e2d122bc"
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
