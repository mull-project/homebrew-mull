class MullAT19 < Formula
  desc "Practical mutation testing for C and C++: Clang/LLVM 19 plugin"
  homepage "https://github.com/mull-project/mull"
  version "0.40.0"
  license "Apache-2.0"

  depends_on "llvm@19"
  depends_on "mull-project/mull/mull"
  depends_on :macos

  on_macos do
    on_arm do
      url "https://dl.cloudsmith.io/public/mull-project/mull-stable/raw/names/mull-19/versions/0.40.0/Mull-19-0.40.0-LLVM-19.1.7-macOS-aarch64-26.7.3.zip"
      sha256 "b660d83b53870efc31ac1b77a4e815d868e29f17a4b5c8c9e096ad1d65fb2efe"
    end
  end

  conflicts_with "mull-nightly@19", because: "both install mull-ir-frontend-19"
  conflicts_with "mull-testing@19", because: "both install mull-ir-frontend-19"
  def install
    # Homebrew stages into the archive's sole top-level dir (lib/)
    lib.install "mull-ir-frontend-19"
    # Deprecated versioned names of the tools from mull-project/mull/mull
    bin.install_symlink Formula["mull-project/mull/mull"].opt_bin/"mull-runner" => "mull-runner-19"
    bin.install_symlink Formula["mull-project/mull/mull"].opt_bin/"mull-reporter" => "mull-reporter-19"
  end

  def caveats
    <<~EOS
      Mull has been installed with LLVM 19 support.

      mull-runner and mull-reporter come from mull-project/mull/mull.
      mull-instrument and mull-rewriter come from mull-extras@19.

      The Clang plugin is installed at:
        #{HOMEBREW_PREFIX}/lib/mull-ir-frontend-19

      Usage with clang:
        clang -fpass-plugin=#{HOMEBREW_PREFIX}/lib/mull-ir-frontend-19 ...
    EOS
  end

  test do
    # The linked mull-runner finds plugins in HOMEBREW_PREFIX/lib
    assert_match "mull-ir-frontend-19", shell_output("#{HOMEBREW_PREFIX}/bin/mull-runner --version")
  end
end
