class Agentdeckd < Formula
  desc "Local agent daemon and session manager for AgentDeck"
  homepage "https://github.com/mantou132/AgentDeck"
  version "1.3.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mantou132/AgentDeck/releases/download/v1.3.4/agentdeckd-aarch64-apple-darwin.tar.gz"
      sha256 "bf8f02b014f50bbb452904d250b928aa59721f6f29dac95961284a10f9d85fd4"
    end
    on_intel do
      url "https://github.com/mantou132/AgentDeck/releases/download/v1.3.4/agentdeckd-x86_64-apple-darwin.tar.gz"
      sha256 "3d9239abd86fbd2dae3b1b69c39b84c3696ef8fa9f0ea8eee9dca94f04123f9e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mantou132/AgentDeck/releases/download/v1.3.4/agentdeckd-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0ae1fe0a86b1b2bbe99469ff07883b902ad0d798971e0c8c2c4262c963b9028b"
    end
    on_intel do
      url "https://github.com/mantou132/AgentDeck/releases/download/v1.3.4/agentdeckd-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c1318b32a4b3aeda6450fcdd23ab394a366cca24127c2e83df8ecb5a41a4bcb7"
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
