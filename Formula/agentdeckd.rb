class Agentdeckd < Formula
  desc "Local agent daemon and session manager for AgentDeck"
  homepage "https://github.com/mantou132/AgentDeck"
  version "1.2.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mantou132/AgentDeck/releases/download/v1.2.8/agentdeckd-aarch64-apple-darwin.tar.gz"
      sha256 "5ef12046ffaa6791e2268d27cb6abfd867ccdc6e586b4271572edbaf11640935"
    end
    on_intel do
      url "https://github.com/mantou132/AgentDeck/releases/download/v1.2.8/agentdeckd-x86_64-apple-darwin.tar.gz"
      sha256 "f932e22b5c24d9e2618775d9de0ab9ac058dc61920a141d935aa31bc29d9747f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mantou132/AgentDeck/releases/download/v1.2.8/agentdeckd-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2bdbe942ea787cffaafc8c373f31b699cd8e47add5588d21e1df9c49d97b398a"
    end
    on_intel do
      url "https://github.com/mantou132/AgentDeck/releases/download/v1.2.8/agentdeckd-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "36fce3173a509f374ffd2ed576e461a9f9f07ad6eac219d879e1eab79709c2e8"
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
