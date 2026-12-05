class Agentdeckd < Formula
  desc "Local agent daemon and session manager for AgentDeck"
  homepage "https://github.com/mantou132/AgentDeck"
  version "1.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mantou132/AgentDeck/releases/download/v1.2.1/agentdeckd-aarch64-apple-darwin.tar.gz"
      sha256 "74786d7b7b763a1068faa26a74f05d6983d25a68bb52257202d9e3e367f18edb"
    end
    on_intel do
      url "https://github.com/mantou132/AgentDeck/releases/download/v1.2.1/agentdeckd-x86_64-apple-darwin.tar.gz"
      sha256 "67856edd87b0a9320fbde4d33e9a0999a9b8786739169dbf891c16d3ea616cc0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mantou132/AgentDeck/releases/download/v1.2.1/agentdeckd-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ad039de183b2f9671ccc9d8f4285bddf69b31ae28fb69d4aeb31453eea325f0e"
    end
    on_intel do
      url "https://github.com/mantou132/AgentDeck/releases/download/v1.2.1/agentdeckd-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c11849f923b8a8c71f662a34417831afab6bcefc415362ea860ba23cc67a2c3c"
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
