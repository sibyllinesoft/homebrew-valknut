class Valknut < Formula
  desc "AI-powered code analysis and refactoring assistant"
  homepage "https://github.com/sibyllinesoft/valknut"
  url "https://github.com/sibyllinesoft/valknut/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "c9692ba26c54141bfff381e0c81e5c470098bac90779125e51e282dabb59046b"
  license "MIT"
  head "https://github.com/sibyllinesoft/valknut.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "build", "--release", "--locked"
    bin.install "target/release/valknut"
  end

  test do
    assert_match "valknut", shell_output("#{bin}/valknut --version")
    
    # Test help command
    assert_match "Analyze your codebase", shell_output("#{bin}/valknut --help")
    
    # Test list-languages command
    output = shell_output("#{bin}/valknut list-languages")
    assert_match "Python", output
    assert_match "Rust", output
  end
end