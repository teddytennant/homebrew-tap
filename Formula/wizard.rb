class Wizard < Formula
  desc "One line. Your sovereign agent. Self-extending. Bring any model"
  homepage "https://github.com/teddytennant/wizard"
  license all_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/teddytennant/wizard/releases/download/v2026.12.16/wizard-aarch64-apple-darwin.tar.gz"
      sha256 "1c8451ead39040b4a05cd20b592dcf8a13426fa92bfdd12c5597faf32c9456c8"
    end
    on_intel do
      url "https://github.com/teddytennant/wizard/releases/download/v2026.12.16/wizard-x86_64-apple-darwin.tar.gz"
      sha256 "df5e51ddc1744053c614db8de7a7094f09cb969b57001a20724b0abb85cc74c0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/teddytennant/wizard/releases/download/v2026.12.16/wizard-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7bf6cc1ec6d411a279628d403a9085c4bfb1cc8c10c512a0f0a6348af924eedc"
    end
    on_intel do
      url "https://github.com/teddytennant/wizard/releases/download/v2026.12.16/wizard-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "01d390a4dd1a5db6ddd7f7e1399261bff091c55f5767b3be665c7fe1a27e3b81"
    end
  end

  def install
    bin.install "wizard", "wizard-ui-opencode", "wizard-ui-pi", "wizard-ui-codex",
                "wizard-ui-grok", "wizard-ui-claude", "wizard-tui"
  end

  test do
    assert_match(/^wizard 2026\.12\.16$/, shell_output("#{bin}/wizard --version"))
  end
end
