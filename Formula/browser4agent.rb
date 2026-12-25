class Browser4agent < Formula
  desc "MCP server that reads browser tab content and controls the browser"
  homepage "https://github.com/mantou132/browser4agent"
  version "0.8.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mantou132/browser4agent/releases/download/v0.8.2/browser4agent-aarch64-apple-darwin.tar.gz"
      sha256 "742efc08ab2dc96725f555dbc62e9416ffd1db48e008e2e9a3490e227a6dfd55"
    end
    on_intel do
      url "https://github.com/mantou132/browser4agent/releases/download/v0.8.2/browser4agent-x86_64-apple-darwin.tar.gz"
      sha256 "6fef76fa8b5f4abd33c1a020782d5d71e3768d125c6e94059e1682aa7c6f5214"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mantou132/browser4agent/releases/download/v0.8.2/browser4agent-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fa73100c1a83b563852178703d1405c883fd02d19ddc84f759fb3f3477cba3de"
    end
    on_intel do
      url "https://github.com/mantou132/browser4agent/releases/download/v0.8.2/browser4agent-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ed27a623bc1fd18f4d5fc821c8f47c8b7021b3f17913f6d6257b6caef9c404c1"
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
