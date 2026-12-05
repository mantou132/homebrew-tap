class Agentdeckd < Formula
  desc "Local agent daemon and session manager for AgentDeck"
  homepage "https://github.com/mantou132/AgentDeck"
  version "1.2.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mantou132/AgentDeck/releases/download/v1.2.5/agentdeckd-aarch64-apple-darwin.tar.gz"
      sha256 "84b40e9305bb9e16d990e32a65665edbe1158d2af6c08767625ff262d1aafdd7"
    end
    on_intel do
      url "https://github.com/mantou132/AgentDeck/releases/download/v1.2.5/agentdeckd-x86_64-apple-darwin.tar.gz"
      sha256 "df2cf8b4e0ccec7e93e4e5ce3a1d8480449ee752f9f883ca3d1d1286254c882b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mantou132/AgentDeck/releases/download/v1.2.5/agentdeckd-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f7a48d8e7a72813e9eebfcd71dbeea3c492eae2c292797eded6fc1335d4f477d"
    end
    on_intel do
      url "https://github.com/mantou132/AgentDeck/releases/download/v1.2.5/agentdeckd-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "20e26d3c0463d625a2579080d54a00757542f082f229ea88e271a9cdaf18dea4"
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
