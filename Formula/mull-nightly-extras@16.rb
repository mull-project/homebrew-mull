class MullNightlyExtrasAT16 < Formula
  desc "Practical mutation testing for C and C++: Clang/LLVM 16 extra tools - Nightly"
  homepage "https://github.com/mull-project/mull"
  version "0.40.0.trunk1798024699"
  license "Apache-2.0"

  livecheck do
    skip "Nightly builds are updated automatically"
  end

  depends_on "llvm@16"
  depends_on "mull-project/mull/mull-nightly"
  depends_on :macos

  on_macos do
    on_arm do
      url "https://dl.cloudsmith.io/public/mull-project/mull-nightly/raw/names/mull-extras-16/versions/0.40.0.trunk1798024699/Mull-Extras-16-0.40.0.trunk1798024699-LLVM-16.0.6-macOS-aarch64-26.7.3.zip"
      sha256 "ccc73f9b6daf87d13adf85ee23fdb2ae4c74ab373cc2584e93e2feb3638f3285"
    end
  end

  conflicts_with "mull-extras@16", because: "both install mull-rewriter-16"
  conflicts_with "mull-testing-extras@16", because: "both install mull-rewriter-16"
  def install
    # Homebrew stages into the archive's sole top-level dir (bin/)
    bin.install "mull-instrument-16"
    bin.install "mull-rewriter-16"
  end

  def caveats
    <<~EOS
      Mull NIGHTLY extra tools have been installed with LLVM 16 support.

      This is a development build and may be unstable.

      Binaries installed:
        mull-instrument-16
        mull-rewriter-16

      Their mutants run with mull-runner from mull-project/mull/mull-nightly.
    EOS
  end

  test do
    assert_match "mull-instrument-16", shell_output("#{bin}/mull-instrument-16 --help")
    assert_match "mull-rewriter-16", shell_output("#{bin}/mull-rewriter-16 --help")
  end
end
