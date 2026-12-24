class Browser4agent < Formula
  desc "MCP server that reads browser tab content and controls the browser"
  homepage "https://github.com/mantou132/browser4agent"
  version "0.8.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mantou132/browser4agent/releases/download/v0.8.1/browser4agent-aarch64-apple-darwin.tar.gz"
      sha256 "060bc2f5defd0abf13a279ffb1ef75816204488da97180dc687f0d02af72a019"
    end
    on_intel do
      url "https://github.com/mantou132/browser4agent/releases/download/v0.8.1/browser4agent-x86_64-apple-darwin.tar.gz"
      sha256 "487c0d439d1f45789620eb52d8850499e538d4cc7134d241bf3a2af73113bed1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mantou132/browser4agent/releases/download/v0.8.1/browser4agent-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "65f2e7625f39beccd9f3770b717df44f9b2ac15ebdf9e652b84caa2fa48679dc"
    end
    on_intel do
      url "https://github.com/mantou132/browser4agent/releases/download/v0.8.1/browser4agent-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9c1244841caf9a7729e34ac215d7f4da122c39992677592718f0485a7b3e7bab"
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
