class Bloomnote < Formula
  desc "Command-line and MCP launcher for Bloomnote on macOS"
  homepage "https://bloomnote.ink"
  url "https://github.com/bloomnote-app/bloomnote-cli/releases/download/v0.2.1/bloomnote-homebrew-0.2.1.tar.gz"
  sha256 "76e6336cc6ad022a25215cbe72d5e1614becc24c8a614849da90c7f93e6d9291"
  license "MIT"

  depends_on :macos

  def install
    bin.install "bloomnote"
  end

  def caveats
    <<~EOS
      `bloomnote` is a lightweight launcher that delegates to the signed CLI
      bundled inside Bloomnote.app:

        1. Install and open Bloomnote for macOS: https://bloomnote.ink
        2. MCP & CLI Service is enabled by default in Settings -> MCP & CLI.
        3. Verify with: bloomnote status

      If Bloomnote.app is installed outside /Applications, set:
        export BLOOMNOTE_APP_PATH="/path/to/Bloomnote.app"
    EOS
  end

  test do
    mock_cli = testpath/"mock-bloomnote"
    mock_cli.write <<~SH
      #!/bin/zsh
      echo "bloomnote-cli #{version}"
    SH
    chmod 0755, mock_cli

    output = shell_output("BLOOMNOTE_CLI_PATH=#{mock_cli} #{bin}/bloomnote --version")
    assert_match "bloomnote-cli #{version}", output
  end
end
