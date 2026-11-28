class Agentdeckd < Formula
  desc "Local agent daemon and session manager for AgentDeck"
  homepage "https://github.com/mantou132/AgentDeck"
  version "1.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mantou132/AgentDeck/releases/download/v1.0.0/agentdeckd-aarch64-apple-darwin.tar.gz"
      sha256 "343953e68c681625591b443eab20be73b84e3b729e2ba8db32555bde9af83f1d"
    end
    on_intel do
      url "https://github.com/mantou132/AgentDeck/releases/download/v1.0.0/agentdeckd-x86_64-apple-darwin.tar.gz"
      sha256 "0768e82f90d9a21f23323b30fdb038a74276d1ce54dfb6a9b0dae03e8f772c3e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/mantou132/AgentDeck/releases/download/v1.0.0/agentdeckd-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "559733ce04a119ac280287ad72d78643d70cc171a7122da62d280c3aca94878f"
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
