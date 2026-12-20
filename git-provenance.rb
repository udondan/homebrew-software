# typed: false
# frozen_string_literal: true

class GitProvenance < Formula
  desc "Hidden, encrypted provenance stamps for git commits"
  homepage "https://github.com/udondan/git-provenance"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/udondan/git-provenance/releases/download/v0.1.0/git-provenance-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "0862cc1ba81b9cc4b19504d6a41621135d91a3bf01e7654acacec6e70ffafd8a"
    end
    on_intel do
      url "https://github.com/udondan/git-provenance/releases/download/v0.1.0/git-provenance-0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "8a5cde87bfb7c0ad702f2fdbed22d6555ed92b0ab91846e67e74fea832c1e423"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/udondan/git-provenance/releases/download/v0.1.0/git-provenance-0.1.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7a722be8169191c77661b913d21b4b6fafbbeb81780af65b5099260b9e6a948a"
    end
    on_intel do
      url "https://github.com/udondan/git-provenance/releases/download/v0.1.0/git-provenance-0.1.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9e4cc3657c8efb3ae55c7b9de56b4e1e866cd152322d28d1c4e7b85d32509ec9"
    end
  end

  def install
    bin.install "git-provenance"
  end

  test do
    assert_match "git-provenance <command>", shell_output("#{bin}/git-provenance 2>&1", 2)
  end
end
