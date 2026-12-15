class Wizard < Formula
  desc "One line. Your sovereign agent. Self-extending. Bring any model"
  homepage "https://github.com/teddytennant/wizard"
  license all_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/teddytennant/wizard/releases/download/v2026.12.15/wizard-aarch64-apple-darwin.tar.gz"
      sha256 "744ab0e0a54880a4c04d61f39863ffcd11e5b82b2f6aaee07f97e61cf39c4993"
    end
    on_intel do
      url "https://github.com/teddytennant/wizard/releases/download/v2026.12.15/wizard-x86_64-apple-darwin.tar.gz"
      sha256 "5f0ce5ead5385f848f898a4b8eb89cde75d7ca5b83b399181445316b79b2b808"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/teddytennant/wizard/releases/download/v2026.12.15/wizard-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "10f0ca5db672769d1d311d9310e548d038d4e15e70ba9f396a4e7bb564288908"
    end
    on_intel do
      url "https://github.com/teddytennant/wizard/releases/download/v2026.12.15/wizard-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e9b3dd5f5ecaadb93a5317ddd329f2769c29f3efe6e56a3e639642e375e1a7a4"
    end
  end

  def install
    bin.install "wizard", "wizard-ui-opencode", "wizard-ui-pi", "wizard-ui-codex",
                "wizard-ui-grok", "wizard-ui-claude", "wizard-tui"
  end

  test do
    assert_match(/^wizard 2026\.12\.15$/, shell_output("#{bin}/wizard --version"))
  end
end
