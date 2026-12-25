class Chronocopy < Formula
  desc "Back up folders to a NAS share with dated snapshots"
  homepage "https://github.com/chronocopy/app"
  url "https://github.com/chronocopy/app/releases/download/v1.3.0/chronocopy-1.3.0-macos-arm64.tar.gz"
  sha256 "f322467b6db5dce9d32befd440ef0c6dea78d6eb13515258a6735cb9a8e72bf6"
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
