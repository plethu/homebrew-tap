class Recite < Formula
  desc "Command-line interface for Recite projects."
  homepage "https://recite.plethu.co.uk"
  version "0.2.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/plethu/recite/releases/download/v0.2.0/recite-aarch64-apple-darwin.tar.xz"
      sha256 "c7f3485a96d5c981d24cd56d52ef67bb2cbc631a94dfae5466e5752363477d94"
    end
    if Hardware::CPU.intel?
      url "https://github.com/plethu/recite/releases/download/v0.2.0/recite-x86_64-apple-darwin.tar.xz"
      sha256 "28396a6d4ea5a3e39758eaf765193043e225f40f5c94eae75047c556f0247d9c"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/plethu/recite/releases/download/v0.2.0/recite-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "38266445e7dd3dcf7efaca87be18c122c960f2f8ad90b1893a64f10d00d63fba"
    end
    if Hardware::CPU.intel?
      url "https://github.com/plethu/recite/releases/download/v0.2.0/recite-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "4acd576aa9ac468e7ddfc3800de6271172d34e45b022642b32960a6d768ae4b1"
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
