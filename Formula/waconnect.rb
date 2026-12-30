class Waconnect < Formula
  desc "Local WhatsApp MCP server for AI agents"
  homepage "https://github.com/airalabs-hq/waconnect"
  version "2.0.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/airalabs-hq/waconnect/releases/download/v#{version}/waconnect_darwin_arm64.tar.gz"
      sha256 "dad039a083245a8a9722db9f09a20608ff42cfe2e82c055524be9c0c7896c307"
    end
    on_intel do
      url "https://github.com/airalabs-hq/waconnect/releases/download/v#{version}/waconnect_darwin_amd64.tar.gz"
      sha256 "d3a24359d5b77bcb6c90b6bed5c57f0471cd21b3f693f2a08cbf725a3052d7a4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/airalabs-hq/waconnect/releases/download/v#{version}/waconnect_linux_arm64.tar.gz"
      sha256 "1112eaece3c080c9be4b04357bc23a7f77d5cf9d7b4ecdbea835b58d9fdf3286"
    end
    on_intel do
      url "https://github.com/airalabs-hq/waconnect/releases/download/v#{version}/waconnect_linux_amd64.tar.gz"
      sha256 "38d24d43272114a7726f3f125f8d52c8cf9f872fb363609429d12352e213cc8a"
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
