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
      url "https://github.com/tontinton/maki/releases/download/v0.8.3/maki-v0.8.3-aarch64-apple-darwin.tar.gz"
      sha256 "7f5b1dc101774128432a5d5df8aa68b9953884e290f65a79b246e672c36967ca"
    end
    on_intel do
      url "https://github.com/tontinton/maki/releases/download/v0.8.3/maki-v0.8.3-x86_64-apple-darwin.tar.gz"
      sha256 "406d06403774151c27238b3dd26e9e21bca20ae5a0bd1f9d71f5e10b3097deac"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tontinton/maki/releases/download/v0.8.3/maki-v0.8.3-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c86f7148e7f2150f076ccf019aab8156432ce55875c464c25d0c3d6200c74520"
    end
    on_intel do
      url "https://github.com/tontinton/maki/releases/download/v0.8.3/maki-v0.8.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "85922f11a5a2b320dde80bab2cd069316b700e57c5854770e28d75e75a4e2bbe"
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
