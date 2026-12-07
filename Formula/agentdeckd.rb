class Agentdeckd < Formula
  desc "Local agent daemon and session manager for AgentDeck"
  homepage "https://github.com/mantou132/AgentDeck"
  version "1.2.9"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mantou132/AgentDeck/releases/download/v1.2.9/agentdeckd-aarch64-apple-darwin.tar.gz"
      sha256 "c27fadb37ed009a00c2b5795c6e701f5b5b964764a1f5bbcfd751d16da11b92a"
    end
    on_intel do
      url "https://github.com/mantou132/AgentDeck/releases/download/v1.2.9/agentdeckd-x86_64-apple-darwin.tar.gz"
      sha256 "3699ed92cf0c4a4798c1ef054282708c6daf442f18570ce33434a0a4005015d7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mantou132/AgentDeck/releases/download/v1.2.9/agentdeckd-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4457aff4448665948b2ad6bb485a7e8ae78c345b85c3ad2054fbbb2cfc7f600d"
    end
    on_intel do
      url "https://github.com/mantou132/AgentDeck/releases/download/v1.2.9/agentdeckd-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "054e563528e7c89abc58e06bd4023c1ca3c6c0e2ae869f046c91f4555625b4a1"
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
