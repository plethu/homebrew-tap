class ReciteLsp < Formula
  desc "Language server for Recite source files."
  homepage "https://recite.plethu.co.uk"
  version "0.3.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/plethu/recite/releases/download/v0.3.0/recite-lsp-aarch64-apple-darwin.tar.xz"
      sha256 "33424ecefd97d613e4012c5ed001cfa88ac3dd08cd1ea0fc7da45fa059d7d593"
    end
    if Hardware::CPU.intel?
      url "https://github.com/plethu/recite/releases/download/v0.3.0/recite-lsp-x86_64-apple-darwin.tar.xz"
      sha256 "49789627ddd49cc6f72f917b1401dc110f97a004f04680fc7fb0fca1503fc49c"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/plethu/recite/releases/download/v0.3.0/recite-lsp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "7d476701bd011708571786396a30eeb640c94b68f43b28eac4dfd5d442070468"
    end
    if Hardware::CPU.intel?
      url "https://github.com/plethu/recite/releases/download/v0.3.0/recite-lsp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "e8da1181f8e2b91272d5186abf852e7561dcf86f7c9e46fe95059d51db954058"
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
