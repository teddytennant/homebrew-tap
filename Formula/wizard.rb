class Wizard < Formula
  desc "One line. Your sovereign agent. Self-extending. Bring any model"
  homepage "https://github.com/teddytennant/wizard"
  license all_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/teddytennant/wizard/releases/download/v2026.12.18/wizard-aarch64-apple-darwin.tar.gz"
      sha256 "f604103b4339e30d49e0b383e16f939fd96d95a4eee156b073f00db2587095ca"
    end
    on_intel do
      url "https://github.com/teddytennant/wizard/releases/download/v2026.12.18/wizard-x86_64-apple-darwin.tar.gz"
      sha256 "06b810b81b710761c2d560affbfca31fc1c1bcb3b88c66d5154271df39e74957"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/teddytennant/wizard/releases/download/v2026.12.18/wizard-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "14f3721358aaf373cf348ec37e4b007bd07a6911095dcd58b1ac29f99a8f713d"
    end
    on_intel do
      url "https://github.com/teddytennant/wizard/releases/download/v2026.12.18/wizard-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2411f3e2c99e6af3afd15beb0f77deae7c0de56e40f080f9405290c00abe345e"
    end
  end

  def install
    bin.install "wizard", "wizard-ui-opencode", "wizard-ui-pi", "wizard-ui-codex",
                "wizard-ui-grok", "wizard-ui-claude", "wizard-tui"
  end

  test do
    assert_match(/^wizard 2026\.12\.18$/, shell_output("#{bin}/wizard --version"))
  end
end
