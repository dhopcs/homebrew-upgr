class Upgr < Formula
  desc "One frontend for every package manager: upgrade, search, install and remove from a CLI or a GUI"
  homepage "https://github.com/dhopcs/upgr"
  version "0.2.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/dhopcs/upgr/releases/download/v0.2.2/upgr-aarch64-apple-darwin.tar.xz"
      sha256 "29b4844dc03c3c5f454402f2cc212ca7f5472f0ddf296c50db8009c65a6ba71d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dhopcs/upgr/releases/download/v0.2.2/upgr-x86_64-apple-darwin.tar.xz"
      sha256 "26141b48f32bb8d132973a6cd359084c806db0ccd1012678e0a45866d0b22a45"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/dhopcs/upgr/releases/download/v0.2.2/upgr-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "bdbc19d1429ff833215294d01aaf667e6222aba3a9182ee9343ced493ecdb77e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dhopcs/upgr/releases/download/v0.2.2/upgr-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "ceb2f0c52bef0df855a41a74dcd353a72315bac8530aee12f8251a9d3100caa8"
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
