class Jef < Formula
  desc "Run git operations across every first-level git repository of a directory"
  homepage "https://github.com/shateelahmed/jef#readme"
  version "1.0.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/shateelahmed/jef/releases/download/v1.0.0/jef-aarch64-apple-darwin.tar.xz"
      sha256 "03c20a1e1da1afde5827384e17fd6d69d0f8ae89edc34738c3c6ddb56e2d8711"
    end
    if Hardware::CPU.intel?
      url "https://github.com/shateelahmed/jef/releases/download/v1.0.0/jef-x86_64-apple-darwin.tar.xz"
      sha256 "61fb76a44365160bf5ead8ff84ac17cdc0cf14ddc3eec4d6333ba08abfd8a9fb"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/shateelahmed/jef/releases/download/v1.0.0/jef-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "5e7306a06d8c5bd3642470ef5a9843c67a092cc67eb6b8f7ac851ae3a7ce5647"
    end
    if Hardware::CPU.intel?
      url "https://github.com/shateelahmed/jef/releases/download/v1.0.0/jef-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "c7847c979be5ec2596b9168f84a9980d6724abe4fdcd5476fc12597b55d42179"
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
