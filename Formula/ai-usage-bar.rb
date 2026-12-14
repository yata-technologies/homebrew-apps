class AiUsageBar < Formula
  desc "Menu bar meter for Claude and OpenAI (Codex) plan usage limits"
  homepage "https://github.com/yata-technologies/ai-usage-bar"
  url "https://github.com/yata-technologies/ai-usage-bar/archive/refs/tags/v0.3.2.tar.gz"
  sha256 "b804d6cfff2128c9664291a129e121ef116f0597c2df854f632b68b5d591bc89"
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
