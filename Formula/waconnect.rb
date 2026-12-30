class Waconnect < Formula
  desc "Local WhatsApp MCP server for AI agents"
  homepage "https://github.com/airalabs-hq/waconnect"
  version "2.0.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/airalabs-hq/waconnect/releases/download/v#{version}/waconnect_darwin_arm64.tar.gz"
      sha256 "fa069c7a0ad18ebfb685685611d406224216dacebc366beae863880f380fb999"
    end
    on_intel do
      url "https://github.com/airalabs-hq/waconnect/releases/download/v#{version}/waconnect_darwin_amd64.tar.gz"
      sha256 "4b36aa88a79733208e7ef7e7beb52888ccd6dbc326b4fcbf6b5b84b5f4a9cab5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/airalabs-hq/waconnect/releases/download/v#{version}/waconnect_linux_arm64.tar.gz"
      sha256 "989f5cc404de3ec86d66c8da6c60ff5a1eba7f8fbbbaa2be3f78d5cde4df6dd3"
    end
    on_intel do
      url "https://github.com/airalabs-hq/waconnect/releases/download/v#{version}/waconnect_linux_amd64.tar.gz"
      sha256 "1ac3f215e410d7bf582ee3c0f1630f60b2205e43bda57c559b354134624adc40"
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
