class Agentdeckd < Formula
  desc "Local agent daemon and session manager for AgentDeck"
  homepage "https://github.com/mantou132/AgentDeck"
  version "1.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mantou132/AgentDeck/releases/download/v1.3.0/agentdeckd-aarch64-apple-darwin.tar.gz"
      sha256 "03c469454553ba0ae88e9efc4bb6309d31466cc28c92394502466701618074d0"
    end
    on_intel do
      url "https://github.com/mantou132/AgentDeck/releases/download/v1.3.0/agentdeckd-x86_64-apple-darwin.tar.gz"
      sha256 "8d2361de208f8d8b3a4d0ff5db1f4bdfe4bc01443302224d054e5557da2c73ec"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mantou132/AgentDeck/releases/download/v1.3.0/agentdeckd-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a5b80f1cf596d56637b9a39490ec2b3e6c044718733bb7636c121b45cac45e56"
    end
    on_intel do
      url "https://github.com/mantou132/AgentDeck/releases/download/v1.3.0/agentdeckd-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a9e97809c96474fed240f7ab4c7b2821e589beff8c42ed70d8c510adc67b347e"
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
