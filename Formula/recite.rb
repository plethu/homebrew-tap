class Recite < Formula
  desc "Command-line interface for Recite projects."
  homepage "https://recite.plethu.co.uk"
  version "0.3.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/plethu/recite/releases/download/v0.3.1/recite-aarch64-apple-darwin.tar.xz"
      sha256 "35987e9cb4d8b16851ea446149608e48aafe50a64431a1989728e25cf2f061ae"
    end
    if Hardware::CPU.intel?
      url "https://github.com/plethu/recite/releases/download/v0.3.1/recite-x86_64-apple-darwin.tar.xz"
      sha256 "7f619fc5df4ff3c740354382b0e8e81b293c275c99f96c7c521bc0f7d9c3cdfc"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/plethu/recite/releases/download/v0.3.1/recite-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "e5429ed1661d3cde30b47a2ac710e53ea16810e2b698a2cb4a91470fd59b6d12"
    end
    if Hardware::CPU.intel?
      url "https://github.com/plethu/recite/releases/download/v0.3.1/recite-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "5675633378f2fe9d1b52a6d7682da1a0678307425a4d5e4ed33315aef433fe26"
    end
  end
  license any_of: ["MIT", "Apache-2.0"]

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin": {},
    "x86_64-pc-windows-gnu": {},
    "x86_64-unknown-linux-gnu": {}
  }

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "recite"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "recite"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "recite"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "recite"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
