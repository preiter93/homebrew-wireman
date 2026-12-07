class Wireman < Formula
  desc "Wireman: A grpc client for the terminal"
  homepage "https://github.com/preiter93/wireman"
  version "0.6.0"
  license "MIT"
  head "https://github.com/preiter93/wireman.git", branch: "main"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/preiter93/wireman/releases/download/v0.6.0/wireman-0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "4c272de71d0da191cb0c8b7c36cca59540a1253289de3f175929577c475efc88"
    else
      url "https://github.com/preiter93/wireman/releases/download/v0.6.0/wireman-0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "51cab4e4b86e83ca7645c51b7bd715bf1e2d7211e342bc4d5a7560966d45ac5a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/preiter93/wireman/releases/download/v0.6.0/wireman-0.6.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1ab097a506a40907d5102e1d8718b7a9914baaf2a699974af17827e27e4d19f3"
    else
      url "https://github.com/preiter93/wireman/releases/download/v0.6.0/wireman-0.6.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "434ccecd253e377e7706d99df095bb3bf1ce5fb7e958b8589b7eef50ed373887"
    end
  end
  
  def install
    bin.install "wireman"
  end

  test do
    system "#{bin}/wireman", "--version"
  end
end
