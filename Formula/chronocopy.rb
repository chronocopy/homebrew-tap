class Chronocopy < Formula
  desc "Back up folders to a NAS share with dated snapshots"
  homepage "https://github.com/chronocopy/app"
  url "https://github.com/chronocopy/app/releases/download/v1.0.0/chronocopy-1.0.0-macos-arm64.tar.gz"
  sha256 "f4ec221cd92f95d09da2be73ac3b42bff39b16741825f7a9c56bb1010867b46c"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "chronocopy"
  end

  def caveats
    <<~EOS
      If you use scheduled backups, run `chronocopy schedule install` again after each
      upgrade, with the same options as before.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/chronocopy --version")
  end
end
