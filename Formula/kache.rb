class Kache < Formula
  desc "Zero-copy, content-addressed build cache for Rust, C/C++ and more"
  homepage "https://kunobi.ninja/product/kache"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/kunobi-ninja/kache/releases/download/v2.5.1/kache-aarch64-apple-darwin.tar.gz"
      sha256 "012c57eb31c29f6ee29d575bf70a8fd5b27dce86a0c89447a40619b1c517a809"
    end
    on_intel do
      url "https://github.com/kunobi-ninja/kache/releases/download/v2.5.1/kache-x86_64-apple-darwin.tar.gz"
      sha256 "dcf87ab0ccaeba1402cac9b371c221ee507ec4e0eaab9399c42453a178fb8c8b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kunobi-ninja/kache/releases/download/v2.5.1/kache-aarch64-unknown-linux-musl.tar.gz"
      sha256 "183f6c69006fe37741bd0c2deb56747815349f7760695262dbca71b1bb83de93"
    end
    on_intel do
      url "https://github.com/kunobi-ninja/kache/releases/download/v2.5.1/kache-x86_64-unknown-linux-musl.tar.gz"
      sha256 "af8c4f205bde66cf650efd35d9d912f9d631e3a19cbe410850600186cb9d00f1"
    end
  end

  def install
    bin.install %w[kache kache-engine]
    generate_completions_from_executable(bin/"kache", "completions")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kache --version")
    assert_match "\"command\": \"doctor\"", shell_output("#{bin}/kache doctor --json")
  end
end
