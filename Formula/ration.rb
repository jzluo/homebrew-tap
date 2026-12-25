class Ration < Formula
  desc "Lightweight job queue and resource scheduler"
  homepage "https://github.com/jzluo/rationd"
  version "0.3.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jzluo/rationd/releases/download/v0.3.0/rationd-aarch64-apple-darwin.tar.gz"
      sha256 "10b3403dc1d61c55a33414c61695b1d872309f94fe421c7a5f07564f02c9faa6"
    end
    if Hardware::CPU.intel?
      url "https://github.com/jzluo/rationd/releases/download/v0.3.0/rationd-x86_64-apple-darwin.tar.gz"
      sha256 "83602be489538435e56f7778fe85708ce5acc35352829051a3776f4e0d98eafe"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/jzluo/rationd/releases/download/v0.3.0/rationd-aarch64-unknown-linux-musl.tar.gz"
      sha256 "58e872bf3a08ca16607a3c77e89829934bf36355c9a30681123f60331e60b6f9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/jzluo/rationd/releases/download/v0.3.0/rationd-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8e795429c32e0fbe42c6752cb14556bb0a5ebeea652c5168809a943935802227"
    end
  end
  license "Apache-2.0"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":               {},
    "aarch64-unknown-linux-gnu":          {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static":  {},
    "x86_64-apple-darwin":                {},
    "x86_64-unknown-linux-gnu":           {},
    "x86_64-unknown-linux-musl-dynamic":  {},
    "x86_64-unknown-linux-musl-static":   {},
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
      bin.install "ration"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "ration"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "ration"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "ration"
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
