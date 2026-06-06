class Habitos < Formula
  desc "Local-first AI-powered terminal OS for personal execution"
  homepage "https://github.com/av-feaster/habitos"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/av-feaster/habitos/releases/download/v#{version}/habitos-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "a28457e2f0dba2d08a4eddaafdaa43d4ea6a69cba2dd685ffb1d0739d22dfd30"
    end

    on_intel do
      url "https://github.com/av-feaster/habitos/releases/download/v#{version}/habitos-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "dc3b1c01c8198b9ec2d8fbe97bc889683ff53afc0d19ce6639af923301e6b891"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/av-feaster/habitos/releases/download/v#{version}/habitos-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0872780bd3be6f60c2d54c5ff57e1539fac4414d2fa04e9fac7bb637222ac402"
    end
  end

  def install
    bin.install "habitos"
  end

  test do
    assert_match "habitos #{version}", shell_output("#{bin}/habitos --version")
  end
end
