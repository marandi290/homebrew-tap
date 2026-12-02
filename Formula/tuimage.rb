class Tuimage < Formula
  desc "Offline HD TUI Image Viewer & Gallery for WezTerm"
  homepage "https://github.com/marandi290/tuimage"
  version "0.1.0"
  license "MIT"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/marandi290/tuimage/releases/download/v0.1.0/tuimage-linux-x86_64.tar.gz"
      sha256 "39624d2da4de804ddf87e0dd837f42c7dce0761efd9854ae4e628d41b71bfd0d"
    else
      url "https://github.com/marandi290/tuimage/archive/refs/tags/v0.1.0.tar.gz"
      sha256 "4bfe5db6329642282896626d58020e742c715e2b7d4465a6b16f73dc1c2e094f"
      depends_on "rust" => :build
    end
  end

  on_macos do
    url "https://github.com/marandi290/tuimage/archive/refs/tags/v0.1.0.tar.gz"
    sha256 "4bfe5db6329642282896626d58020e742c715e2b7d4465a6b16f73dc1c2e094f"
    depends_on "rust" => :build
  end

  def install
    if OS.linux? && Hardware::CPU.intel?
      bin.install "tuimage"
    else
      system "cargo", "install", *std_cargo_args
    end
  end

  test do
    assert_match "Offline HD TUI Image Viewer", shell_output("#{bin}/tuimage --help")
  end
end
