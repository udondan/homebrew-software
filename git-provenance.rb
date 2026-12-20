# typed: false
# frozen_string_literal: true

class GitProvenance < Formula
  desc "Hidden, encrypted provenance stamps for git commits"
  homepage "https://github.com/udondan/git-provenance"
  version "0.2.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/udondan/git-provenance/releases/download/v0.2.2/git-provenance-0.2.2-aarch64-apple-darwin.tar.gz"
      sha256 "c91fe72c2034f5064a19c00ab6520edd58ec1f8118e578602d9be38addab820d"
    end
    on_intel do
      url "https://github.com/udondan/git-provenance/releases/download/v0.2.2/git-provenance-0.2.2-x86_64-apple-darwin.tar.gz"
      sha256 "089a09ce0b7a0b6d804d45eba9a2ce79ef94cf9d1a0a5931ba10c784ae93d0f5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/udondan/git-provenance/releases/download/v0.2.2/git-provenance-0.2.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "925f18c2fcc25faf4635f9d0dbb9e82ba56f0fcdf33220fa8949635c71a45f6c"
    end
    on_intel do
      url "https://github.com/udondan/git-provenance/releases/download/v0.2.2/git-provenance-0.2.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "208f0fa50770476c187706dca50b5a85cc3c923ccc15948e7b42c376a3a3492b"
    end
  end

  def install
    bin.install "git-provenance"
  end

  test do
    assert_match "git-provenance <command>", shell_output("#{bin}/git-provenance 2>&1", 2)
  end
end
