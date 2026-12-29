class Waconnect < Formula
  desc "Local WhatsApp MCP server for AI agents"
  homepage "https://github.com/airalabs-hq/waconnect"
  version "2.0.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/airalabs-hq/waconnect/releases/download/v#{version}/waconnect_darwin_arm64.tar.gz"
      sha256 "94aeb8eff711fe78892e6c175a19adeb93169fa20a802be8064ac4f2f3c030b9"
    end
    on_intel do
      url "https://github.com/airalabs-hq/waconnect/releases/download/v#{version}/waconnect_darwin_amd64.tar.gz"
      sha256 "f5f33ee4e4d89953ae126c826248857f2ee0dbd4c819023097361abb39609e47"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/airalabs-hq/waconnect/releases/download/v#{version}/waconnect_linux_arm64.tar.gz"
      sha256 "edde82b39cb881f1a202ed5a718f360a3414704ad1e68bbc8135bf5ba3eb6d46"
    end
    on_intel do
      url "https://github.com/airalabs-hq/waconnect/releases/download/v#{version}/waconnect_linux_amd64.tar.gz"
      sha256 "b16f54ae247a8e74844da56e152eed3bb04e3afa967fd69e520ac5cd39f35268"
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
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/waconnect version")
  end
end
