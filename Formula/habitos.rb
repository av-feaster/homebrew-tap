class Habitos < Formula
  desc "Local-first AI-powered terminal OS for personal execution"
  homepage "https://github.com/av-feaster/habitos"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/av-feaster/habitos/releases/download/v#{version}/habitos-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "c9bfc714541b966ecb48d05136ddc1a13eac9c9a0cee88e3b22fcd56af784c2c"
    end

    on_intel do
      url "https://github.com/av-feaster/habitos/releases/download/v#{version}/habitos-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "08d843092067792b1ae7652b491bfd4209dc089e7d4af943acdd704d6038c1ee"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/av-feaster/habitos/releases/download/v#{version}/habitos-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d578af2d63e13e61bc1ac2db8ae9e25982c2db36f33f335889a59b754d328d79"
    end
  end

  def install
    bin.install "habitos"
  end

  test do
    assert_match "habitos #{version}", shell_output("#{bin}/habitos --version")
  end
end
