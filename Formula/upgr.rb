class Upgr < Formula
  desc "One frontend for every package manager: upgrade, search, install and remove from a CLI or a GUI"
  homepage "https://github.com/dhopcs/upgr"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/dhopcs/upgr/releases/download/v0.1.0/upgr-aarch64-apple-darwin.tar.xz"
      sha256 "c2323d2eabf936fd270ab504659dcd312ebf68eea9db756806c57400398e0b16"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dhopcs/upgr/releases/download/v0.1.0/upgr-x86_64-apple-darwin.tar.xz"
      sha256 "c8d17c605b30f8c9db366ed45fc500e3130e118bac555a91ba55bb7c4dbbde8a"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/dhopcs/upgr/releases/download/v0.1.0/upgr-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "1a1ad41adad6b8e766e086670b7188c2e3dac26c243c4cc3ce4192b7e4e25b32"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dhopcs/upgr/releases/download/v0.1.0/upgr-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "8fd24a436b4387b5161f14238268ae2facee17aede7a9cfe63a9d17f17fa7441"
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
