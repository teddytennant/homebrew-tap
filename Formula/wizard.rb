class Wizard < Formula
  desc "One line. Your sovereign agent. Self-extending. Bring any model"
  homepage "https://github.com/teddytennant/wizard"
  license all_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/teddytennant/wizard/releases/download/v2026.11.28/wizard-aarch64-apple-darwin.tar.gz"
      sha256 "392fd1f423127cb82a3ed3106aa3c8ebe416226129461e21e1f0b51babeed600"
    end
    on_intel do
      url "https://github.com/teddytennant/wizard/releases/download/v2026.11.28/wizard-x86_64-apple-darwin.tar.gz"
      sha256 "33ee37cf13e1716e3913df1783b92575425382f990524ea3f813661ae244b172"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/teddytennant/wizard/releases/download/v2026.11.28/wizard-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "84ead34f965dfd117bb0d6462e3e4b7bff0441b17bff8f9ea7ef68e39c5e5028"
    end
    on_intel do
      url "https://github.com/teddytennant/wizard/releases/download/v2026.11.28/wizard-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "88bce5e9d649e1484dc0caa7f9d85289b469bfd452d80a6b1ed04402a241c0cf"
    end
  end

  def install
    bin.install "wizard", "wizard-ui-opencode", "wizard-ui-pi", "wizard-ui-codex", "wizard-ui-grok",
                "wizard-ui-jcode", "wizard-ui-claude"
  end

  test do
    assert_match(/^wizard 2026\.11\.28$/, shell_output("#{bin}/wizard --version"))
  end
end
