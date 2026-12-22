class Jef < Formula
  desc "Run git operations across every first-level git repository of a directory"
  homepage "https://github.com/shateelahmed/jef#readme"
  version "1.1.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/shateelahmed/jef/releases/download/v1.1.2/jef-aarch64-apple-darwin.tar.xz"
      sha256 "7a76244b552ac56f9b11d5941ce2850fe17fde80ae8e14d99a6b70d5d0e521f5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/shateelahmed/jef/releases/download/v1.1.2/jef-x86_64-apple-darwin.tar.xz"
      sha256 "94c021c37161130bc991e5b179373e305ddd3e9c3f544d4d6eef94a76d57cfa2"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/shateelahmed/jef/releases/download/v1.1.2/jef-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "2d2fa33b280fb995c79cbcfc4e92e0230ade1894ca6a55e6b7935f283b2cc0bc"
    end
    if Hardware::CPU.intel?
      url "https://github.com/shateelahmed/jef/releases/download/v1.1.2/jef-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "d26183ec33817e14201ed6b00aeaf926d8fd8643c24930c70124ebc3b856407d"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-pc-windows-gnu":     {},
    "x86_64-unknown-linux-gnu":  {},
  }.freeze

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
      bin.install "jef"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "jef"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "jef"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "jef"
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
