class Upgr < Formula
  desc "One frontend for every package manager: upgrade, search, install and remove from a CLI or a GUI"
  homepage "https://github.com/dhopcs/upgr"
  version "0.2.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/dhopcs/upgr/releases/download/v0.2.1/upgr-aarch64-apple-darwin.tar.xz"
      sha256 "9c7e764e6acf3167b60752a4107f8538418b652736231eea4b81b1ce19603f0b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dhopcs/upgr/releases/download/v0.2.1/upgr-x86_64-apple-darwin.tar.xz"
      sha256 "a96fd2fda888d30376f4addfa5a25f927a6e4d951e06b8d8a40399d94806bbed"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/dhopcs/upgr/releases/download/v0.2.1/upgr-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "1fafffe057e03ffed940113cdd72d302f1de2e5ad1d02f6d86acc1d55c1b8f91"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dhopcs/upgr/releases/download/v0.2.1/upgr-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "aec16144ecec89af5dd6fe5634b79a54eda6f185a5a572390561363e6040dcda"
    end
  end
  license any_of: ["MIT", "Apache-2.0"]

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {},
    "aarch64-pc-windows-gnu": {},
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
      bin.install "upgr"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "upgr"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "upgr"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "upgr"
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
