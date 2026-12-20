# typed: false
# frozen_string_literal: true

class GitProvenance < Formula
  desc "Hidden, encrypted provenance stamps for git commits"
  homepage "https://github.com/udondan/git-provenance"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/udondan/git-provenance/releases/download/v0.2.0/git-provenance-0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "6b6883188c95019bafa81dda8d1ecc40bbeb3778a3f62d816bc1dc36e0802dc8"
    end
    on_intel do
      url "https://github.com/udondan/git-provenance/releases/download/v0.2.0/git-provenance-0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "55e92a10861b2ce848256e44ffc1ba007f0719d29d3b71c498ab918cbfeff811"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/udondan/git-provenance/releases/download/v0.2.0/git-provenance-0.2.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "653e50eacbf5ba99a4011eb21a37e4759aa2a3eb4984ba1aaf92ae2c661073dc"
    end
    on_intel do
      url "https://github.com/udondan/git-provenance/releases/download/v0.2.0/git-provenance-0.2.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d7b7417e4de91a5ed93e897e41ab2d4acd93fdc334768b74203290ea3eb14686"
    end
  end

  def install
    bin.install "git-provenance"
  end

  test do
    assert_match "git-provenance <command>", shell_output("#{bin}/git-provenance 2>&1", 2)
  end
end
