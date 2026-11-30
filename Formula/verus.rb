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
      url "https://github.com/verus-lang/verus/releases/download/release/0.2026.11.29.f823b28/verus-0.2026.11.29.f823b28-arm64-macos.zip"
      sha256 "ba1f2414ad310b244e5ce69d92346cce69f63d03a3ebb74e452f5e064335e45d"
    end
    on_intel do
      url "https://github.com/verus-lang/verus/releases/download/release/0.2026.11.29.f823b28/verus-0.2026.11.29.f823b28-x86-macos.zip"
      sha256 "41e7fc6f9b479404c2b62eaaa3ba3ea818e0b5aa7841afb51cafc5419f2d989c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/verus-lang/verus/releases/download/release/0.2026.11.29.f823b28/verus-0.2026.11.29.f823b28-arm64-linux.zip"
      sha256 "04d4734090552428266cf1b15435f0b604603c4b9ec02dbb1dd1120e62bc3e09"
    end
    on_intel do
      url "https://github.com/verus-lang/verus/releases/download/release/0.2026.11.29.f823b28/verus-0.2026.11.29.f823b28-x86-linux.zip"
      sha256 "1cb9ec46bb68674a46697f1abb50b2471eda7bd91604cc5fca616821678acb16"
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
