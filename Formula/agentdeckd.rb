class Agentdeckd < Formula
  desc "Local agent daemon and session manager for AgentDeck"
  homepage "https://github.com/mantou132/AgentDeck"
  version "1.3.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mantou132/AgentDeck/releases/download/v1.3.6/agentdeckd-aarch64-apple-darwin.tar.gz"
      sha256 "f2356976b81b01da2a438ae92741df216ee98b98d5c816c311b445fae09f72ad"
    end
    on_intel do
      url "https://github.com/mantou132/AgentDeck/releases/download/v1.3.6/agentdeckd-x86_64-apple-darwin.tar.gz"
      sha256 "6a4a4d0399f8de09a1f1b59f901d5b3ff1809207209a1b23ec6a6d6e5047ab7e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mantou132/AgentDeck/releases/download/v1.3.6/agentdeckd-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "48b4a43e530027052652081114d3003b8cd295686d8290f9bd673f01d05a6ae3"
    end
    on_intel do
      url "https://github.com/mantou132/AgentDeck/releases/download/v1.3.6/agentdeckd-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "549aecaa4030cf9c2d44f31d28ceb73a6bb8030e34d7ccacbbcd0fd25f501cf0"
    end
  end

  def install
    bin.install "agentdeckd"
  end

  def caveats
    <<~EOS
      Run `agentdeckd` to start the local agent daemon and session manager.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agentdeckd --version")
  end
end
