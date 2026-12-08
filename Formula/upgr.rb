class Upgr < Formula
  desc "One frontend for every package manager: upgrade, search, install and remove from a CLI or a GUI"
  homepage "https://github.com/dhopcs/upgr"
  version "0.2.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/dhopcs/upgr/releases/download/v0.2.0/upgr-aarch64-apple-darwin.tar.xz"
      sha256 "5702cf1f2d579a3df4b1a88a5abf53630df27e1c56007730e6f0bdd2e126031f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dhopcs/upgr/releases/download/v0.2.0/upgr-x86_64-apple-darwin.tar.xz"
      sha256 "c5616afd1480b4c7cb812caf52d912cea16be67e4b73e072f05a33dc643aecc2"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/dhopcs/upgr/releases/download/v0.2.0/upgr-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "e1dac2fb476f56d43771776feaa4535bb8c409c95d330b4127f3ab36c0183a85"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dhopcs/upgr/releases/download/v0.2.0/upgr-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "0ab84781627157def9c61f91ce1ad683aeeb5ba0914168e0ef882cab1410562d"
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
