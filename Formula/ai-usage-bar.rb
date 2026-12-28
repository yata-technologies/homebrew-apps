class AiUsageBar < Formula
  desc "Menu bar meter for Claude and OpenAI (Codex) plan usage limits"
  homepage "https://github.com/yata-technologies/ai-usage-bar"
  url "https://github.com/yata-technologies/ai-usage-bar/archive/refs/tags/v0.5.1.tar.gz"
  sha256 "1c447caaad8fa205f25c5a44822173c8be93141d45191f53dea3cd8e4ebc79c9"
  license "MIT"
  head "https://github.com/yata-technologies/ai-usage-bar.git", branch: "main"

  depends_on macos: :ventura

  def install
    system "scripts/bundle.sh", buildpath/"dist"
    prefix.install buildpath/"dist/AIUsageBar.app"
    bin.write_exec_script prefix/"AIUsageBar.app/Contents/MacOS/AIUsageBar"
    mv bin/"AIUsageBar", bin/"ai-usage-bar"
  end

  service do
    run [opt_prefix/"AIUsageBar.app/Contents/MacOS/AIUsageBar"]
    keep_alive successful_exit: false
    process_type :interactive
  end

  def caveats
    <<~EOS
      To show it in the menu bar (and start at login):
        brew services start ai-usage-bar
      To check what it reads:
        ai-usage-bar --print
      Claude usage is read from the usage cache Claude Code keeps in .claude.json.
      A status line running ai-usage-bar --record-claude-usage is optional.
      Codex usage is read from local session logs.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ai-usage-bar --version")
  end
end
