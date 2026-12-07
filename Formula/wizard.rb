class Wizard < Formula
  desc "One line. Your sovereign agent. Self-extending. Bring any model"
  homepage "https://github.com/teddytennant/wizard"
  license all_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/teddytennant/wizard/releases/download/v2026.12.7/wizard-aarch64-apple-darwin.tar.gz"
      sha256 "771a17f3f651061046f4c6e3e1d52b69a7a7686f2a2416e3d6ef7bd307a14470"
    end
    on_intel do
      url "https://github.com/teddytennant/wizard/releases/download/v2026.12.7/wizard-x86_64-apple-darwin.tar.gz"
      sha256 "c784776caa076274701adfd41c06d83b5590ebbecb4ea925ee95b09b9c480ccd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/teddytennant/wizard/releases/download/v2026.12.7/wizard-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a6de667c20faec586cc90787d2152b5b0477f2aa67f5d7e58816d6384260cbaa"
    end
    on_intel do
      url "https://github.com/teddytennant/wizard/releases/download/v2026.12.7/wizard-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "003ed69980c5fff3dd19d84fa5ee19e5a6f9270d67f917cfd8a84da06827ff20"
    end
  end

  def install
    bin.install "wizard", "wizard-ui-opencode", "wizard-ui-pi", "wizard-ui-codex",
                "wizard-ui-grok", "wizard-ui-claude", "wizard-tui"
  end

  test do
    assert_match(/^wizard 2026\.12\.7$/, shell_output("#{bin}/wizard --version"))
  end
end
