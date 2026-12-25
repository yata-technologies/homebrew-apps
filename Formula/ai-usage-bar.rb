class AiUsageBar < Formula
  desc "Menu bar meter for Claude and OpenAI (Codex) plan usage limits"
  homepage "https://github.com/yata-technologies/ai-usage-bar"
  url "https://github.com/yata-technologies/ai-usage-bar/archive/refs/tags/v0.4.1.tar.gz"
  sha256 "ee0b3bc35d0093e187174bf519e395510c3b3ecacba36db59c7e1186b2b961e4"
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
      Requires Claude Code and/or Codex CLI to be signed in on this Mac.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ai-usage-bar --version")
  end
end
