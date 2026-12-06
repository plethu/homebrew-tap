class ReciteLsp < Formula
  desc "Language server for Recite source files."
  homepage "https://recite.plethu.co.uk"
  version "0.2.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/plethu/recite/releases/download/v0.2.0/recite-lsp-aarch64-apple-darwin.tar.xz"
      sha256 "e426ee85dcb6e17420b4af801d4cbc2a0192bc87b6db24b957d3fb376547f38b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/plethu/recite/releases/download/v0.2.0/recite-lsp-x86_64-apple-darwin.tar.xz"
      sha256 "bed08af75dbfc2858f7d937944df8654f5792c652a565b0fd7c40ced7f74d2cb"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/plethu/recite/releases/download/v0.2.0/recite-lsp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "2d70dc12eb312b55f0ae90be18e7e9cf456ad908e01e099df3cb23cfd121a274"
    end
    if Hardware::CPU.intel?
      url "https://github.com/plethu/recite/releases/download/v0.2.0/recite-lsp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "529e59034530d0879c720c60dfdc12efb6a4c9b1b4dec6d477db8e4ade6daa28"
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
      bin.install "recite-lsp"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "recite-lsp"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "recite-lsp"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "recite-lsp"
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
