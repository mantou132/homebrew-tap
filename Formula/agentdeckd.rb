class Agentdeckd < Formula
  desc "Local agent daemon and session manager for AgentDeck"
  homepage "https://github.com/mantou132/AgentDeck"
  version "1.2.10"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mantou132/AgentDeck/releases/download/v1.2.10/agentdeckd-aarch64-apple-darwin.tar.gz"
      sha256 "b3168c827d6794efa114d0982522774f18adc1f18019321e719eb6d224dd8cc3"
    end
    on_intel do
      url "https://github.com/mantou132/AgentDeck/releases/download/v1.2.10/agentdeckd-x86_64-apple-darwin.tar.gz"
      sha256 "5622076c01e3955adc422594902c455f848de9283f37ec405fcb78d48ce3154c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mantou132/AgentDeck/releases/download/v1.2.10/agentdeckd-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d9b9396c59f28c88f0ef02f9575ce1c3ec52854537f7fea1630d5006d9422702"
    end
    on_intel do
      url "https://github.com/mantou132/AgentDeck/releases/download/v1.2.10/agentdeckd-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e5cf6b15a13b6a178b5acc5473ed2bbdb8d6e8ce57cead258dc4d526c59dd474"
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
