class Agentdeckd < Formula
  desc "Local agent daemon and session manager for AgentDeck"
  homepage "https://github.com/mantou132/AgentDeck"
  version "1.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mantou132/AgentDeck/releases/download/v1.1.0/agentdeckd-aarch64-apple-darwin.tar.gz"
      sha256 "576869d44c7f677488a763906a091c765227c7c4c5884360328586db631fb888"
    end
    on_intel do
      url "https://github.com/mantou132/AgentDeck/releases/download/v1.1.0/agentdeckd-x86_64-apple-darwin.tar.gz"
      sha256 "ad3e406274b0c7fa80c668b80773b0f9dd997d7569bcd45344476e3357b31bdd"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/mantou132/AgentDeck/releases/download/v1.1.0/agentdeckd-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "427a24cda36cd2796e87557af51bfa7cae94d9c3283f88a81048c6f3905fe52a"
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
