class Browser4agent < Formula
  desc "MCP server that reads browser tab content and controls the browser"
  homepage "https://github.com/mantou132/browser4agent"
  version "0.6.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mantou132/browser4agent/releases/download/v0.6.2/browser4agent-aarch64-apple-darwin.tar.gz"
      sha256 "fa740fd885a064d71fbb216e3265be605cecc7057a110501636ced1f4022fa83"
    end
    on_intel do
      url "https://github.com/mantou132/browser4agent/releases/download/v0.6.2/browser4agent-x86_64-apple-darwin.tar.gz"
      sha256 "defb7918f026578964890fcae70bab7efc2ede26161343eb169ff30796c1f946"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mantou132/browser4agent/releases/download/v0.6.2/browser4agent-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5bdfcf3bb873f2d276c48fb91b7db56f23e1c281b4d639d6f73069f93b4242bd"
    end
    on_intel do
      url "https://github.com/mantou132/browser4agent/releases/download/v0.6.2/browser4agent-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6b044965d869054e08edcfa683f8be31eb3c21886a7a4752b43f82ecf5907a77"
    end
  end

  def install
    bin.install "browser4agent"
  end

  def caveats
    <<~EOS
      Run `browser4agent` to register the native messaging host
      and configure your MCP clients (Codex / Claude / VS Code / Cursor / Zed).
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/browser4agent --version")
  end
end
