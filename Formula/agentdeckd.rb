class Agentdeckd < Formula
  desc "Local agent daemon and session manager for AgentDeck"
  homepage "https://github.com/mantou132/AgentDeck"
  version "1.3.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mantou132/AgentDeck/releases/download/v1.3.5/agentdeckd-aarch64-apple-darwin.tar.gz"
      sha256 "71b4195e84b7764a25f48d5d900c30f51c7c5e574bfbe19aedacc16bda2af8a6"
    end
    on_intel do
      url "https://github.com/mantou132/AgentDeck/releases/download/v1.3.5/agentdeckd-x86_64-apple-darwin.tar.gz"
      sha256 "04ff8cadeff5055794eac312f8c37f860ec0f9eacafd82817b12794da0d2e8a8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mantou132/AgentDeck/releases/download/v1.3.5/agentdeckd-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7a124fa0ad0b4b55c0f4a5b5b1bb877bc6e52f58633690643ded3d288e1ecd58"
    end
    on_intel do
      url "https://github.com/mantou132/AgentDeck/releases/download/v1.3.5/agentdeckd-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8a199b70b1e86bf487eb004ff8fb7bcbccba81d4e4284d057b8d7350c12d616c"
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
