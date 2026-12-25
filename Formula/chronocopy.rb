class Chronocopy < Formula
  desc "Back up folders to a NAS share with dated snapshots"
  homepage "https://github.com/chronocopy/app"
  url "https://github.com/chronocopy/app/releases/download/v1.3.1/chronocopy-1.3.1-macos-arm64.tar.gz"
  sha256 "0e6224fc7642ffa0a0a8c5f2c31ccb454ff525aefbb89f0188e51415271ed938"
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
