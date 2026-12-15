class Agentdeckd < Formula
  desc "Local agent daemon and session manager for AgentDeck"
  homepage "https://github.com/mantou132/AgentDeck"
  version "1.3.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mantou132/AgentDeck/releases/download/v1.3.1/agentdeckd-aarch64-apple-darwin.tar.gz"
      sha256 "0cc26ada07f3bffe4112f0997804872ae11019cb1b0404e825f31dd6b1e7471f"
    end
    on_intel do
      url "https://github.com/mantou132/AgentDeck/releases/download/v1.3.1/agentdeckd-x86_64-apple-darwin.tar.gz"
      sha256 "0fe18bfbba2900b24231fd19506fe49ec0e7fd32bfcd3b422737123c8937f85a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mantou132/AgentDeck/releases/download/v1.3.1/agentdeckd-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f80e091e0709852add6c3bc1fb8a11687caf4f12f3bd2f008817b16edfdc9260"
    end
    on_intel do
      url "https://github.com/mantou132/AgentDeck/releases/download/v1.3.1/agentdeckd-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e0c25a5bcd668e07fda654cac6af50834390db1be8be58a2cf17680326752051"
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
