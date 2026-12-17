class Ration < Formula
  desc "Lightweight job queue and resource scheduler"
  homepage "https://github.com/jzluo/rationd"
  version "0.2.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jzluo/rationd/releases/download/v0.2.0/rationd-aarch64-apple-darwin.tar.gz"
      sha256 "840082bbffc81208993097d420e03734bbbea4c5eed679e6202a896bbd0e6018"
    end
    if Hardware::CPU.intel?
      url "https://github.com/jzluo/rationd/releases/download/v0.2.0/rationd-x86_64-apple-darwin.tar.gz"
      sha256 "04917389e5c1b33bcc5860c2661e88aceeaa4bf05a11be7a67061991d8c7d83e"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/jzluo/rationd/releases/download/v0.2.0/rationd-aarch64-unknown-linux-musl.tar.gz"
      sha256 "703aeb4a151f39409ab71f8da6959f5dcd217e6f2d3e90bce56d063013143d61"
    end
    if Hardware::CPU.intel?
      url "https://github.com/jzluo/rationd/releases/download/v0.2.0/rationd-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4ebf63e5a4301e839b23d95140e6993be5055482bb84879d8ec9925f72f69829"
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
