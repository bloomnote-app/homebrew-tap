class Bloomnote < Formula
  desc "Command-line and MCP launcher for Bloomnote on macOS"
  homepage "https://bloomnote.fun"
  url "https://github.com/bloomnote-app/bloomnote-cli/releases/download/v0.2.0/bloomnote-homebrew-0.2.0.tar.gz"
  sha256 "72a31927086f629c055da1070a3929ef2bba83ffc473b594f6fa68e11ff75e75"
  license "MIT"

  depends_on :macos

  def install
    bin.install "bloomnote"
  end

  def caveats
    <<~EOS
      `bloomnote` is a lightweight launcher that delegates to the signed CLI
      bundled inside Bloomnote.app:

        1. Install Bloomnote for macOS: https://bloomnote.fun
        2. Open Bloomnote -> Settings -> AI Skill and enable Local AI Control.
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
