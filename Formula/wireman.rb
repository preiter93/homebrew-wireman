class Wireman < Formula
  desc "Wireman: A grpc client for the terminal"
  homepage "https://github.com/preiter93/wireman"
  version "0.4.0"
  license "MIT"
  head "https://github.com/preiter93/wireman.git", branch: "main"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/preiter93/wireman/releases/download/v0.4.0/wireman-0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "a4e585ca4a550c483994ab0888d1aefc06974f333a9ca1175cebb7a79cd53c91"
    else
      url "https://github.com/preiter93/wireman/releases/download/v0.4.0/wireman-0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "5e090feeb8cb845dda2f5f51a0ed480c47660b9dcaedfb26784b1686bcb4fa4f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/preiter93/wireman/releases/download/v0.4.0/wireman-0.4.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e67b13139d26607491c612b160223904eb6c2d4134b6d048b709f92f8d97753b"
    else
      url "https://github.com/preiter93/wireman/releases/download/v0.4.0/wireman-0.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3043ab467d9e1f604f0a4120fbe97dae5d2deac759f209eb8882c61f9a4abb14"
    end
  end
  
  def install
    bin.install "wireman"
  end

  test do
    system "#{bin}/wireman", "--version"
  end
end
