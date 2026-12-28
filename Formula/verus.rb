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
      url "https://github.com/verus-lang/verus/releases/download/release/0.2026.12.27.fb52791/verus-0.2026.12.27.fb52791-arm64-macos.zip"
      sha256 "9aa31006c93e010339b03eabcee58125ea1e92fdf31816a2d50788462eb720cd"
    end
    on_intel do
      url "https://github.com/verus-lang/verus/releases/download/release/0.2026.12.27.fb52791/verus-0.2026.12.27.fb52791-x86-macos.zip"
      sha256 "edd33299a44ad7c545499a7bf7e1d22b675410cff25166a3a9a47ecdf80de3fa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/verus-lang/verus/releases/download/release/0.2026.12.27.fb52791/verus-0.2026.12.27.fb52791-arm64-linux.zip"
      sha256 "ddbe77ddad5d4b790c0cad567b45a1445baab3bc12335178791467f7e223f7a2"
    end
    on_intel do
      url "https://github.com/verus-lang/verus/releases/download/release/0.2026.12.27.fb52791/verus-0.2026.12.27.fb52791-x86-linux.zip"
      sha256 "5ba9497f2f90cf652b3aced4b5cb259cac6345b69f47c4c704c6a8702e78ac75"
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
