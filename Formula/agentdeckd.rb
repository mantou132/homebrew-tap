class Agentdeckd < Formula
  desc "Local agent daemon and session manager for AgentDeck"
  homepage "https://github.com/mantou132/AgentDeck"
  version "1.2.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mantou132/AgentDeck/releases/download/v1.2.6/agentdeckd-aarch64-apple-darwin.tar.gz"
      sha256 "57b38473dd5154bb680da9c80a5574136066d474601e87196a31b8f7aed60be7"
    end
    on_intel do
      url "https://github.com/mantou132/AgentDeck/releases/download/v1.2.6/agentdeckd-x86_64-apple-darwin.tar.gz"
      sha256 "685e4be8c2e815870743855ac8e7c2bc8eee093643459f42474c0b2166f54f77"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mantou132/AgentDeck/releases/download/v1.2.6/agentdeckd-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b381afdadd7386fe1787f2fd4f04a5dbd6605342067ff250e58e59757719da55"
    end
    on_intel do
      url "https://github.com/mantou132/AgentDeck/releases/download/v1.2.6/agentdeckd-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b35fa7adfbbb744100ca1be9e6aca896b1043bfffb58f9de2cc6d6af6a5aba0c"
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
