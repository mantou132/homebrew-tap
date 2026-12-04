class Agentdeckd < Formula
  desc "Local agent daemon and session manager for AgentDeck"
  homepage "https://github.com/mantou132/AgentDeck"
  version "1.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mantou132/AgentDeck/releases/download/v1.2.0/agentdeckd-aarch64-apple-darwin.tar.gz"
      sha256 "7cd5c7b796d2968151d148823f2171a68647f06a53f1318d7a2d4b167f258041"
    end
    on_intel do
      url "https://github.com/mantou132/AgentDeck/releases/download/v1.2.0/agentdeckd-x86_64-apple-darwin.tar.gz"
      sha256 "18a9701bb0593f7536fde416e856e97abeb9e20377f2a65bb013c8ac33e84f38"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mantou132/AgentDeck/releases/download/v1.2.0/agentdeckd-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4f791741e578edb427fe2af68ad57aca8fb37f02a99aea78a5958eeb5d73d802"
    end
    on_intel do
      url "https://github.com/mantou132/AgentDeck/releases/download/v1.2.0/agentdeckd-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6bbfb0d3de3814a81d476345a1ac0cc6488af10071b5d973c213827fa431278f"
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
