class Habitos < Formula
  desc "Local-first AI-powered terminal OS for personal execution"
  homepage "https://github.com/av-feaster/habitos"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/av-feaster/habitos/releases/download/v#{version}/habitos-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "c3441f55a78ace08da6f2bdd6c8cef8c21640d7a7c9ecb26bf12159c246969be"
    end

    on_intel do
      url "https://github.com/av-feaster/habitos/releases/download/v#{version}/habitos-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "36774ed55adc1986985b0bd9c152c08ea94f1cb6d95bdec7e968eef39dbc8cf6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/av-feaster/habitos/releases/download/v#{version}/habitos-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e0ddec1b90fc67a56e751c91cedf6b4ad8ce7ec2c61e3847a632c67a71985a8b"
    end
  end

  def install
    bin.install "habitos"
  end

  test do
    assert_match "habitos #{version}", shell_output("#{bin}/habitos --version")
  end
end
