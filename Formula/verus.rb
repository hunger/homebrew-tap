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
      url "https://github.com/verus-lang/verus/releases/download/release/0.2026.12.13.c2ee748/verus-0.2026.12.13.c2ee748-arm64-macos.zip"
      sha256 "cd4dadc450ecead8bc9b52a7e14f8da43d9d38d4fc57f157a23fc06a08afa6e3"
    end
    on_intel do
      url "https://github.com/verus-lang/verus/releases/download/release/0.2026.12.13.c2ee748/verus-0.2026.12.13.c2ee748-x86-macos.zip"
      sha256 "70042d176161d91590d1fc5ba785dcc510ae02ffeec040948108c99a96d2c4ef"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/verus-lang/verus/releases/download/release/0.2026.12.13.c2ee748/verus-0.2026.12.13.c2ee748-arm64-linux.zip"
      sha256 "5911851bd2a2083bf4072359f14d06c57f92c31ab17237f6e75506f3d4dfc5ac"
    end
    on_intel do
      url "https://github.com/verus-lang/verus/releases/download/release/0.2026.12.13.c2ee748/verus-0.2026.12.13.c2ee748-x86-linux.zip"
      sha256 "89abcab3d7c28414c3f6b8a438e67a5d1f45d4432e67a6f565130be60d76e865"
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
