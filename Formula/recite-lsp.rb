class ReciteLsp < Formula
  desc "Language server for Recite source files."
  homepage "https://recite.plethu.co.uk"
  version "0.3.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/plethu/recite/releases/download/v0.3.1/recite-lsp-aarch64-apple-darwin.tar.xz"
      sha256 "f559dafcbfddd1e17bec08096d818c23eb403002640b787e3f2373074ced6182"
    end
    if Hardware::CPU.intel?
      url "https://github.com/plethu/recite/releases/download/v0.3.1/recite-lsp-x86_64-apple-darwin.tar.xz"
      sha256 "d925d531c0a84b9364f0f29a28c86a05bc2379f32add60ead3d7189695ceaf18"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/plethu/recite/releases/download/v0.3.1/recite-lsp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "97aba8da1d05c78cd264db4a6f3cf385041c4a5223606c0417fff1f8f4fd2b5e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/plethu/recite/releases/download/v0.3.1/recite-lsp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "59efed4187b0aafb3f33a5a04e5b9f2bcbea718b67eb00b81c3e382caaaaf6ca"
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
