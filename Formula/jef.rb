class Jef < Formula
  desc "Run git operations across every first-level git repository of a directory"
  homepage "https://github.com/shateelahmed/jef#readme"
  version "1.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/shateelahmed/jef/releases/download/v1.1.0/jef-aarch64-apple-darwin.tar.xz"
      sha256 "3bb815f0366523ab3e8c66386eb130e5ffae4e76b999d6da930e8fb2c3a0f305"
    end
    if Hardware::CPU.intel?
      url "https://github.com/shateelahmed/jef/releases/download/v1.1.0/jef-x86_64-apple-darwin.tar.xz"
      sha256 "253801486291c80e2b7c7e567c9ef411b9d053e4761befdb8e7cac7b9609e9d5"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/shateelahmed/jef/releases/download/v1.1.0/jef-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "94e35f23856d890dee51edb034ef8bb747bb502cea32ef86197e804426338300"
    end
    if Hardware::CPU.intel?
      url "https://github.com/shateelahmed/jef/releases/download/v1.1.0/jef-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "e0981127238fdbbdab8a53a99c948eb8fe5104f3fa0eae07221a9370d59cbdcf"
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
