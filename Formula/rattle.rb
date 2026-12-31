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
      sha256 "c88413d75b7133dba63db1866f9a5101f3d683e49c0fcea21b9b264bcfdebf93"
    end
  end

  def install
    bin.install "rattle"
  end

  test do
    assert_match "rattle", shell_output("#{bin}/rattle --help")
  end
end
