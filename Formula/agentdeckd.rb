class Agentdeckd < Formula
  desc "Local agent daemon and session manager for AgentDeck"
  homepage "https://github.com/mantou132/AgentDeck"
  version "1.2.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mantou132/AgentDeck/releases/download/v1.2.7/agentdeckd-aarch64-apple-darwin.tar.gz"
      sha256 "3a533a7a91703fbe397a9c75f24156d04c972cea855bb300c2d7beea47d81522"
    end
    on_intel do
      url "https://github.com/mantou132/AgentDeck/releases/download/v1.2.7/agentdeckd-x86_64-apple-darwin.tar.gz"
      sha256 "9eb192c8620d1a81dccdf7e479ee9d8e631c20dd8b8e2f1e1795b9f645c4dec1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mantou132/AgentDeck/releases/download/v1.2.7/agentdeckd-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e1c21b74fcbb152ca626c6f0fad5ee94f4ba779053f98c957c7e04d4da76ba9e"
    end
    on_intel do
      url "https://github.com/mantou132/AgentDeck/releases/download/v1.2.7/agentdeckd-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3c01415d164a674465e6acd3da95e046e790d7b811ba4e20ae1ff5fd57b572c0"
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
