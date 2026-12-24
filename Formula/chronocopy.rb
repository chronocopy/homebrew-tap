class Chronocopy < Formula
  desc "Back up folders to a NAS share with dated snapshots"
  homepage "https://github.com/chronocopy/app"
  url "https://github.com/chronocopy/app/releases/download/v1.2.0/chronocopy-1.2.0-macos-arm64.tar.gz"
  sha256 "8f7da4aace0fcfa94f7ee7ee5b02d6b1a6ee0ab1f62ffa55691540a49e502312"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "chronocopy"
    generate_completions_from_executable(bin/"chronocopy", "completions")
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
