class Kuula < Formula
  desc "Local, diarized speech-to-text for Apple Silicon Macs"
  homepage "https://github.com/lightheaded/kuula"
  url "https://github.com/lightheaded/kuula/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "5d6ec7dc467faf3dee2580619a6bb8634ee1d2b5304f16b5b4a1285859a79f58"
  license "MIT"
  head "https://github.com/lightheaded/kuula.git", branch: "main"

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
