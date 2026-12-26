# Rendered from packaging/homebrew/focus.rb.tmpl in mayusuk/Focus by its
# release workflow. Change the template, not this file.
class Focus < Formula
  desc "Keyboard-driven terminal app that keeps your coding-agent work in one place"
  homepage "https://github.com/mayusuk/Focus"
  url "https://github.com/mayusuk/Focus/releases/download/v0.9.0/focus-0.9.0.tar.gz"
  version "0.9.0"
  sha256 "dea653bc96b448f8e62d061f1427172c43391f8d077a89830a750cd6a4f44f6d"
  license "MIT"

  depends_on "go" => :build
  depends_on "gh"
  depends_on :macos
  depends_on "terminal-notifier"
  depends_on "tmux"

  def install
    system "go", "build", *std_go_args(ldflags: "-X main.version=#{version}"), "./cmd/focus"
  end

  def caveats
    <<~EOS
      Next, check what this Mac still needs, add Focus's hooks to your agents,
      and start it:
        focus doctor
        focus hooks install
        focus

      Before you uninstall Focus, take its hooks out of your agents' settings:
        focus hooks remove
    EOS
  end

  test do
    assert_equal "focus #{version}", shell_output("#{bin}/focus --version").strip
  end
end
