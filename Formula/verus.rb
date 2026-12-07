class Verus < Formula
  desc "Verification tool for the Rust programming language"
  homepage "https://verus-lang.github.io/verus"
  license "MIT"

  livecheck do
    url :stable
    regex(%r{release/(\d+(?:\.\d+)*\.[0-9a-f]+)}i)
    strategy :github_latest
  end

  depends_on "rustup"

  on_macos do
    on_arm do
      url "https://github.com/verus-lang/verus/releases/download/release/0.2026.12.06.d8ac11a/verus-0.2026.12.06.d8ac11a-arm64-macos.zip"
      sha256 "b2badb8e5bed98e2b476ee1d1541c0d45a864e5f592b7eba3afa38a9b6421195"
    end
    on_intel do
      url "https://github.com/verus-lang/verus/releases/download/release/0.2026.12.06.d8ac11a/verus-0.2026.12.06.d8ac11a-x86-macos.zip"
      sha256 "4a7b6f9f6428c072466367640352410ce67fc0571121e5d7da860d2aebca7943"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/verus-lang/verus/releases/download/release/0.2026.12.06.d8ac11a/verus-0.2026.12.06.d8ac11a-arm64-linux.zip"
      sha256 "c3efc923d46dbfa1020ef208474613302580981d8f8f289b71172382f68b7828"
    end
    on_intel do
      url "https://github.com/verus-lang/verus/releases/download/release/0.2026.12.06.d8ac11a/verus-0.2026.12.06.d8ac11a-x86-linux.zip"
      sha256 "48b15010f46aa5a8f9bf3452dd8729643db2b99bd536dc74367310e15a156d0e"
    end
  end

  def install
    libexec.install(*buildpath.children)
    bin.install_symlink libexec/"verus"
    bin.install_symlink libexec/"cargo-verus"
    bin.install_symlink libexec/"rust_verify"
    bin.install_symlink libexec/"z3"
  end

  def caveats
    <<~EOS
      verus needs a matching rustup toolchain. Run any verus command to
      print the exact `rustup install` command for this version.
    EOS
  end

  test do
    assert_match "Z3 version", shell_output("#{bin}/z3 --version")
    assert_predicate bin/"verus", :executable?
    assert_predicate bin/"cargo-verus", :executable?
    assert_predicate bin/"rust_verify", :executable?
  end
end
