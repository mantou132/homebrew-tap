class Agentdeckd < Formula
  desc "Local agent daemon and session manager for AgentDeck"
  homepage "https://github.com/mantou132/AgentDeck"
  version "1.3.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mantou132/AgentDeck/releases/download/v1.3.2/agentdeckd-aarch64-apple-darwin.tar.gz"
      sha256 "55e5a7eb0884aa0cae1950983ed570508232524058ec50c9df19272c202e2a40"
    end
    on_intel do
      url "https://github.com/mantou132/AgentDeck/releases/download/v1.3.2/agentdeckd-x86_64-apple-darwin.tar.gz"
      sha256 "fc669c2afcfed0dd9467513198df936670a022cc0a1a7cd6034e935bbe62879d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mantou132/AgentDeck/releases/download/v1.3.2/agentdeckd-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ff8f11de7c651838fbcbb54698b9a4488f547ac995bd9071740cb9f12f1a74f0"
    end
    on_intel do
      url "https://github.com/mantou132/AgentDeck/releases/download/v1.3.2/agentdeckd-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0c8a8cc111187291548c7290efd1c3de8fc07588672567cccd22f5fab955ed2b"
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
