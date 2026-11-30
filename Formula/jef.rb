class Jef < Formula
  desc "Run git operations across every first-level git repository of a directory"
  homepage "https://github.com/shateelahmed/jef#readme"
  version "1.0.0-rc.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/shateelahmed/jef/releases/download/v1.0.0-rc.1/jef-aarch64-apple-darwin.tar.xz"
      sha256 "fe1f5712399cd4018f94591cd6b39103f00b20e54553560bb009334081e757aa"
    end
    if Hardware::CPU.intel?
      url "https://github.com/shateelahmed/jef/releases/download/v1.0.0-rc.1/jef-x86_64-apple-darwin.tar.xz"
      sha256 "074a285699ead57fe231423bf324fb04637876c36aa940e3c69c9de0defa792a"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/shateelahmed/jef/releases/download/v1.0.0-rc.1/jef-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "b687c198b6e0980371ab7a11009595d576b2e8a0b09dc52f96d933185ef54fb8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/shateelahmed/jef/releases/download/v1.0.0-rc.1/jef-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "a9480eea939561fa925fe3fbf3abee8f4461a094e0b4d3a8dc430c84d303f9d1"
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
