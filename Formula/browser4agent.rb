class Browser4agent < Formula
  desc "MCP server that reads browser tab content and controls the browser"
  homepage "https://github.com/mantou132/browser4agent"
  version "0.6.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mantou132/browser4agent/releases/download/v0.6.1/browser4agent-aarch64-apple-darwin.tar.gz"
      sha256 "07d4c9838d17dbf8648bc27f526e183ee8ebd1d129757e344e2a111678d6cfce"
    end
    on_intel do
      url "https://github.com/mantou132/browser4agent/releases/download/v0.6.1/browser4agent-x86_64-apple-darwin.tar.gz"
      sha256 "e195917fa3a53a2e1df03354c56a7b8cc888063152e2253252eb02569c7b1f2a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/mantou132/browser4agent/releases/download/v0.6.1/browser4agent-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4d87aeba79f4f30435bd935525d31b850fe68a95212838985fd0c161ec1dfcbf"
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
