# rattle-cli (v0.1.0)

> **Experimental & Unaudited:** `rattle` v0.1.0 is an early, unaudited CLI for Rattle for Everyone (RFE). Run verification on untrusted packages inside an isolated container or VM.

Command-line client for installing, verifying, and registering packages against a static RFE registry.

class Rattle < Formula
  desc "Static, cryptographically verified package manager for Rattle for Everyone (RFE)"
  homepage "https://github.com/rfe-org/rattle-for-everyone"
  version "0.1.0"
  license "Apache-2.0" # update if you chose MIT or another license

  on_linux do
    on_intel do
      url "https://github.com/rfe-org/rattle-for-everyone/releases/download/v0.1.0/rattle-0.1.0-x86_64-linux.tar.gz"
      sha256 "<YOUR_SHA256_HASH>"
    end
  end

  def install
    bin.install "rattle"
  end

  test do
    assert_match "rattle", shell_output("#{bin}/rattle --help")
  end
end
