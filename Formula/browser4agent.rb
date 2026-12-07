class Browser4agent < Formula
  desc "MCP server that reads browser tab content and controls the browser"
  homepage "https://github.com/mantou132/browser4agent"
  version "0.7.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mantou132/browser4agent/releases/download/v0.7.0/browser4agent-aarch64-apple-darwin.tar.gz"
      sha256 "0e0230ec0005c4fc6ce35baf6066fe96a9839f46a2a89691ab06cb466c8b9f3d"
    end
    on_intel do
      url "https://github.com/mantou132/browser4agent/releases/download/v0.7.0/browser4agent-x86_64-apple-darwin.tar.gz"
      sha256 "786803a99d1b8b760fb97c5d1f4608c48ed1a40ac85a3e49bef51bac65127274"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mantou132/browser4agent/releases/download/v0.7.0/browser4agent-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "283fe85deef99ad61e18074588fafa121e8aa8919953644a14310589305f46ff"
    end
    on_intel do
      url "https://github.com/mantou132/browser4agent/releases/download/v0.7.0/browser4agent-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "371fc0afd6cba5bb8c269bd5caeb59c357c5edbd4eaf8fa17bada360e88795d3"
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
