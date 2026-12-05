class Agentdeckd < Formula
  desc "Local agent daemon and session manager for AgentDeck"
  homepage "https://github.com/mantou132/AgentDeck"
  version "1.2.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mantou132/AgentDeck/releases/download/v1.2.2/agentdeckd-aarch64-apple-darwin.tar.gz"
      sha256 "fd9e9a50dacf1e764bd3e11e8849d3b45cb4c9d60e71a0b961cab886355e59a9"
    end
    on_intel do
      url "https://github.com/mantou132/AgentDeck/releases/download/v1.2.2/agentdeckd-x86_64-apple-darwin.tar.gz"
      sha256 "3a911d51b533d52b69b42a9b961c5dbdf5c570fce3980c6457aa2eaa7b480978"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mantou132/AgentDeck/releases/download/v1.2.2/agentdeckd-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "80e13187b21c607f25c0b0b220d08e6582d96f8f92ea8c1e66fb850948476d8c"
    end
    on_intel do
      url "https://github.com/mantou132/AgentDeck/releases/download/v1.2.2/agentdeckd-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cc7a1bd114ea03c858eef3efe193dbc88b03c5ca243b2e8611f723797beb875e"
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
