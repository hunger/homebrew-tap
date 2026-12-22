class Maki < Formula
  desc "Efficient AI coding agent extendable by neovim-like Lua plugins"
  homepage "https://maki.sh"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/tontinton/maki/releases/download/v0.8.2/maki-v0.8.2-aarch64-apple-darwin.tar.gz"
      sha256 "4594b6ad60707dafd9699e874da49cfb7a8222a57961b4e964a25f98ede059b1"
    end
    on_intel do
      url "https://github.com/tontinton/maki/releases/download/v0.8.2/maki-v0.8.2-x86_64-apple-darwin.tar.gz"
      sha256 "1c44842d3cd750709852264545c953c67ea495621ae8c071e67751a3cc5a2599"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tontinton/maki/releases/download/v0.8.2/maki-v0.8.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1ba0c30ac1c5cfcd2f0d6397f17ca6956bdff04b3b643a2feb430a7fd760a56a"
    end
    on_intel do
      url "https://github.com/tontinton/maki/releases/download/v0.8.2/maki-v0.8.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e7c82eb8221cdc910661a38992b036f0e608b31984b81eabf32b7f40522432d5"
    end
  end

  def install
    bin.install "maki"
  end

  def caveats
    <<~EOS
      maki has a built-in `maki update` command. Do not use it for this
      installation; upgrade with `brew upgrade maki` instead.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/maki --version")
  end
end
