class Agentdeckd < Formula
  desc "Local agent daemon and session manager for AgentDeck"
  homepage "https://github.com/mantou132/AgentDeck"
  version "1.2.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mantou132/AgentDeck/releases/download/v1.2.4/agentdeckd-aarch64-apple-darwin.tar.gz"
      sha256 "bacc86d762def4a682607587b832d735ccd9079a1b1de36aaefcb1ed1552760a"
    end
    on_intel do
      url "https://github.com/mantou132/AgentDeck/releases/download/v1.2.4/agentdeckd-x86_64-apple-darwin.tar.gz"
      sha256 "d17d554a3447673e3c7bf92def51ad21c18f824beccd205e98cbe6ab166d55e0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mantou132/AgentDeck/releases/download/v1.2.4/agentdeckd-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "134a3b3fc8e2aae570d70afa1b4fa09a95271f68966f4a3b0060c24dbb6e36e5"
    end
    on_intel do
      url "https://github.com/mantou132/AgentDeck/releases/download/v1.2.4/agentdeckd-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7649cd16f63f8a90e9b24c9f964d5c430b0ebeab8ba07cd0485b061951ecec16"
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
