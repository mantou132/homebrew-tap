class Agentdeckd < Formula
  desc "Local agent daemon and session manager for AgentDeck"
  homepage "https://github.com/mantou132/AgentDeck"
  version "1.2.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mantou132/AgentDeck/releases/download/v1.2.3/agentdeckd-aarch64-apple-darwin.tar.gz"
      sha256 "d919d4bae41306083f11ac160f35b78dd31c391ef4c9bff2acae413d291d663f"
    end
    on_intel do
      url "https://github.com/mantou132/AgentDeck/releases/download/v1.2.3/agentdeckd-x86_64-apple-darwin.tar.gz"
      sha256 "0a91a8af1fdceadf6d4d201e56165921f445bf4d086384d0d20858222a3d8baf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mantou132/AgentDeck/releases/download/v1.2.3/agentdeckd-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ad74bc8bf313aff4dbdd63be5facf9113bac19b4be0a1767fd4cb8d448e162ae"
    end
    on_intel do
      url "https://github.com/mantou132/AgentDeck/releases/download/v1.2.3/agentdeckd-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "47c8e9d1b6fd23d925ab8a9f200efc60f2814f6af151f72b14cf1472c8d0d9d0"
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
