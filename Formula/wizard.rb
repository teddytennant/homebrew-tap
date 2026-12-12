class Wizard < Formula
  desc "One line. Your sovereign agent. Self-extending. Bring any model"
  homepage "https://github.com/teddytennant/wizard"
  license all_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/teddytennant/wizard/releases/download/v2026.12.12/wizard-aarch64-apple-darwin.tar.gz"
      sha256 "3ef7cf84dba6f2740bc1b7558150580f73d986d3fe65ff38682142488c01a6d3"
    end
    on_intel do
      url "https://github.com/teddytennant/wizard/releases/download/v2026.12.12/wizard-x86_64-apple-darwin.tar.gz"
      sha256 "e87b11408e1cd6a53b85f45c051a097b55b417ffc1c174e2d0390d725511e32d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/teddytennant/wizard/releases/download/v2026.12.12/wizard-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e6d90b9059db57529652b4dc8edcdcdf2b49bb68ef481211b3f2da1ee3cbc386"
    end
    on_intel do
      url "https://github.com/teddytennant/wizard/releases/download/v2026.12.12/wizard-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "31562f23e239898ec95e51e407d51120ebb83b3708346429daf4bec30c04a40e"
    end
  end

  def install
    bin.install "wizard", "wizard-ui-opencode", "wizard-ui-pi", "wizard-ui-codex",
                "wizard-ui-grok", "wizard-ui-claude", "wizard-tui"
  end

  test do
    assert_match(/^wizard 2026\.12\.12$/, shell_output("#{bin}/wizard --version"))
  end
end
