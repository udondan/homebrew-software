# typed: false
# frozen_string_literal: true

class GitProvenance < Formula
  desc "Hidden, encrypted provenance stamps for git commits"
  homepage "https://github.com/udondan/git-provenance"
  version "0.2.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/udondan/git-provenance/releases/download/v0.2.1/git-provenance-0.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "6bcc18bad0f3ad15e58ecb801e95004149c09fed15c0c02ad3c98fbbaafb4f00"
    end
    on_intel do
      url "https://github.com/udondan/git-provenance/releases/download/v0.2.1/git-provenance-0.2.1-x86_64-apple-darwin.tar.gz"
      sha256 "9c9812f70d16e9d2107bb1e9a8855bd36c8295f83ee8ee06ca479a723f16544b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/udondan/git-provenance/releases/download/v0.2.1/git-provenance-0.2.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d763bb89343b1dd0e61945d9123fb20b88c0d48fadb62040817d875827612631"
    end
    on_intel do
      url "https://github.com/udondan/git-provenance/releases/download/v0.2.1/git-provenance-0.2.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "35891e7da1ad929112245276618255a0cfeb45845d617f2f3d1f91274bc77a7e"
    end
  end

  def install
    bin.install "git-provenance"
  end

  test do
    assert_match "git-provenance <command>", shell_output("#{bin}/git-provenance 2>&1", 2)
  end
end
