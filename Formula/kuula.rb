class Kuula < Formula
  desc "Local, diarized speech-to-text for Apple Silicon Macs"
  homepage "https://github.com/lightheaded/kuula"
  url "https://github.com/lightheaded/kuula/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "b6fef0ff50f511e5fa2a7ed6a43d5a11bc6e32db3f3581ce79aac435f2be6a72"
  license "MIT"

  depends_on "python@3.13"
  depends_on "ffmpeg"
  depends_on arch: :arm64

  def install
    python = Formula["python@3.13"].opt_bin/"python3.13"
    system python, "-m", "venv", libexec
    system libexec/"bin/pip", "install", "--no-input", buildpath
    bin.install_symlink libexec/"bin/kuula"
  end

  def caveats
    <<~EOS
      Run the guided setup (models, Voice Memos access, Finder Quick Action):
        kuula setup
    EOS
  end

  test do
    assert_match "kuula", shell_output("#{bin}/kuula --version")
  end
end
