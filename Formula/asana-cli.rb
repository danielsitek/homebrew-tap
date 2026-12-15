class AsanaCli < Formula
  desc "Command-line interface for safe Asana task workflows"
  homepage "https://github.com/danielsitek/asana-cli"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/danielsitek/asana-cli/releases/download/v0.15.0/asana-cli-v0.15.0-darwin-arm64.tar.gz"
      sha256 "9c0399aa81e26eb2a2e430f8c21124d86e059b00b732abacf8cfcf427fb935b9"
    end
    on_intel do
      url "https://github.com/danielsitek/asana-cli/releases/download/v0.15.0/asana-cli-v0.15.0-darwin-x64.tar.gz"
      sha256 "6740c774b05559bdc3596c2342b5df066b60415af6032f9e7b368383ee7725f0"
    end
  end

  def install
    bin.install "asana-cli"
    generate_completions_from_executable bin/"asana-cli", "completion"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/asana-cli --version")
    output = shell_output("#{bin}/asana-cli tasks get invalid --json 2>&1", 2)
    assert_match '"code":"invalid_usage"', output
  end
end
