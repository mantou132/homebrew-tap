class Browser4agent < Formula
  desc "MCP server that reads browser tab content and controls the browser"
  homepage "https://github.com/mantou132/browser4agent"
  version "0.8.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mantou132/browser4agent/releases/download/v0.8.0/browser4agent-aarch64-apple-darwin.tar.gz"
      sha256 "c186c77357491f217af40b0179fb481f53010a939a63907ccd566cf9ba269eef"
    end
    on_intel do
      url "https://github.com/mantou132/browser4agent/releases/download/v0.8.0/browser4agent-x86_64-apple-darwin.tar.gz"
      sha256 "0c6f8f75014436fde66fca23ae8e599b643605578c9158e43ed6304b4d0a3fc5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mantou132/browser4agent/releases/download/v0.8.0/browser4agent-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "364eea456cd4b60d872577834c232203b9022f08f38636328ef460e560c11854"
    end
    on_intel do
      url "https://github.com/mantou132/browser4agent/releases/download/v0.8.0/browser4agent-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "77c7370465864da70db316d9826da14f59f0ace7b316cf3c16bfbdce1e5d2b03"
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
