class No < Formula
  desc "Say no with some pzazz."
  homepage "https://github.com/Punie/no"
  version "0.7.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/Punie/no/releases/download/0.7.0/no-cli-aarch64-apple-darwin.tar.xz"
      sha256 "065d598078dad52db0c124410d2c38699835678bb60e89a3be99390546772d4b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Punie/no/releases/download/0.7.0/no-cli-x86_64-apple-darwin.tar.xz"
      sha256 "f1f0cf15f5818041c02655fda775016b71ce40d4c91770677ed3e5b9ddc9d33e"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/Punie/no/releases/download/0.7.0/no-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "fe50bbcd853e076b9cdee9c7f5deccd34dd8ee887585495af6183a8b36accc2f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Punie/no/releases/download/0.7.0/no-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "d396c3f0284fd1f73f9adf85d1a54cf236b55e42e6f65a85c329d61ad08b95c1"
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
      bin.install "no"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "no"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "no"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "no"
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
