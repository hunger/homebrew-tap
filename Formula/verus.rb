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
      url "https://github.com/verus-lang/verus/releases/download/release/0.2026.12.20.7c69201/verus-0.2026.12.20.7c69201-arm64-macos.zip"
      sha256 "2b4d17369c8e8e19d20455cda8ac057685c0f0735483ea964f99f4c7ba56627c"
    end
    on_intel do
      url "https://github.com/verus-lang/verus/releases/download/release/0.2026.12.20.7c69201/verus-0.2026.12.20.7c69201-x86-macos.zip"
      sha256 "0b9bceedafd35b5965216d9f4fa5e488e4e2fa2c9048e2c5293add2d9e68843a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/verus-lang/verus/releases/download/release/0.2026.12.20.7c69201/verus-0.2026.12.20.7c69201-arm64-linux.zip"
      sha256 "56a7e8e065e86b8fb0532f5543c7290061f8c86b0788d15df8b6a8b1f22bb8aa"
    end
    on_intel do
      url "https://github.com/verus-lang/verus/releases/download/release/0.2026.12.20.7c69201/verus-0.2026.12.20.7c69201-x86-linux.zip"
      sha256 "eadaef1792343e7bb8c220d63411d228d898085f5a66bca79e15754cf443b365"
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
