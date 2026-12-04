class Spotter < Formula
  desc "Pin anything you watch to the Mac menu bar, quiet until it matters"
  homepage "https://spotter.sammatrix.in"
  url "https://github.com/samarthpatel24/Spotter/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "dae891d23c42fe475ae4d33172f55d987ecf932b82db278953cb67366da684cd"
  license "MIT"
  head "https://github.com/samarthpatel24/Spotter.git", branch: "main"

  depends_on macos: :tahoe

  def install
    # built on your Mac with the Command Line Tools; SwiftPM's own sandbox can't run inside Homebrew's
    ENV["SWIFTPM_FLAGS"] = "--disable-sandbox"
    system "tools/build-app.sh", "release", "no-install"
    prefix.install ".build/Spotter.app"
    bin.install_symlink prefix/"Spotter.app/Contents/Helpers/spotter"
  end

  def caveats
    <<~EOS
      Spotter.app is in #{opt_prefix}. To open it from Applications and Spotlight:
        ln -sf #{opt_prefix}/Spotter.app ~/Applications/Spotter.app
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/spotter version")
    (testpath/"t.json").write '{"name":"T","sources":{"a":{"url":"https://example.com/x.json"}},"blocks":[]}'
    assert_equal "ok", shell_output("#{bin}/spotter check #{testpath}/t.json").strip
  end
end
