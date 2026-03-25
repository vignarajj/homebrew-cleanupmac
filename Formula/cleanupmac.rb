class Cleanupmac < Formula
  desc "Interactive macOS developer cache cleanup tool for Apple Silicon"
  homepage "https://github.com/vignarajj/cleanupmac"
  url "https://github.com/vignarajj/cleanupmac/archive/refs/tags/v2.0.0.tar.gz"
  sha256 "e418f98d0c57ae2aab7262bf3ff69d1d47f4a6e8b32430d7f67858f035f2d159"
  license "MIT"

  depends_on :macos

  def install
    bin.install "cleanup_mac.sh" => "cleanupmac"
  end

  def caveats
    <<~EOS
      cleanupmac requires Apple Silicon (arm64) and an interactive terminal.
      Run it with:
        cleanupmac
    EOS
  end

  test do
    # The script requires arm64 + interactive terminal, so just check it exists
    assert_predicate bin/"cleanupmac", :exist?
  end
end
