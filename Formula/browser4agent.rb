class Browser4agent < Formula
  desc "MCP server that reads browser tab content and controls the browser"
  homepage "https://github.com/mantou132/browser4agent"
  version "0.7.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mantou132/browser4agent/releases/download/v0.7.1/browser4agent-aarch64-apple-darwin.tar.gz"
      sha256 "ea62c511ecf1b523cd63ef97a1c370a23ec3a52d515c3a6fa92fe5698c638188"
    end
    on_intel do
      url "https://github.com/mantou132/browser4agent/releases/download/v0.7.1/browser4agent-x86_64-apple-darwin.tar.gz"
      sha256 "ea5cd58b39e4eda0066cd0cc5ac49204cc0371fd8cac03d22cdcb9d0d8f8f1b7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mantou132/browser4agent/releases/download/v0.7.1/browser4agent-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7816b230781efa654532ce527069c9009d95901f590bdb87145912dc39b67fe5"
    end
    on_intel do
      url "https://github.com/mantou132/browser4agent/releases/download/v0.7.1/browser4agent-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cb88c75abbb8b9b266a3d3587066289c2b78560a946b3acb1004e0b693d697eb"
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
