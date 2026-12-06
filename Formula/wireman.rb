class Wireman < Formula
  desc "Wireman: A grpc client for the terminal"
  homepage "https://github.com/preiter93/wireman"
  version "0.5.0"
  license "MIT"
  head "https://github.com/preiter93/wireman.git", branch: "main"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/preiter93/wireman/releases/download/v0.5.0/wireman-0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "fb730558424ba6fb7386d62f2fafc59a94bd2fd43da453f81bbc320071b96d19"
    else
      url "https://github.com/preiter93/wireman/releases/download/v0.5.0/wireman-0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "24ddfcda7b9796f5512faad49155ffbd144b0470a095ea165cddd36664a5aa1a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/preiter93/wireman/releases/download/v0.5.0/wireman-0.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "172ca27a84f4a2276597255789f68507c5054cf867f06d7bbe372ee217761f4e"
    else
      url "https://github.com/preiter93/wireman/releases/download/v0.5.0/wireman-0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a0b9a41549b8f2c886a65aedcefacaa2f81453e0665114215e8b9ea11154ee3a"
    end
  end
  
  def install
    bin.install "wireman"
  end

  test do
    system "#{bin}/wireman", "--version"
  end
end
