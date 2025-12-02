class Valknut < Formula
  desc "AI-powered code analysis and refactoring assistant"
  homepage "https://github.com/sibyllinesoft/valknut"
  url "https://github.com/sibyllinesoft/valknut/archive/refs/tags/v1.3.1.tar.gz"
  sha256 "61634f43156eecc34d935f0d2a805b29e24e2920a8d9f8dbcfbfb1e67cf0f6f2"
  version "1.3.1"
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
