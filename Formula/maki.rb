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
      url "https://github.com/tontinton/maki/releases/download/v0.8.1/maki-v0.8.1-aarch64-apple-darwin.tar.gz"
      sha256 "0b9b14f63fe854fcc23be57af4c4b410b6164498e99e891e619b07578692db9c"
    end
    on_intel do
      url "https://github.com/tontinton/maki/releases/download/v0.8.1/maki-v0.8.1-x86_64-apple-darwin.tar.gz"
      sha256 "a19358c0a810eb594371f3930e8abdcf48413915f3bffce486b03eea1ac1c4a8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tontinton/maki/releases/download/v0.8.1/maki-v0.8.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7e38f39d828394066f6221df74ffe297340adcf38dfcc9b549042019b803c3bd"
    end
    on_intel do
      url "https://github.com/tontinton/maki/releases/download/v0.8.1/maki-v0.8.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f20e1b6889b2ee38d74d940a51826f067b7712b934c69ee4365dc411c8a07acd"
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
