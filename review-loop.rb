# typed: false
# frozen_string_literal: true

class ReviewLoop < Formula
  desc "Work through the findings of AI review bots on pull requests"
  homepage "https://github.com/udondan/review-loop"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/udondan/review-loop/releases/download/v0.1.0/rlp-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "9e9bf66daf2f210e42522b5aa200f2aef7c00e6553e308374a71c03fb20269fd"
    end
    on_intel do
      url "https://github.com/udondan/review-loop/releases/download/v0.1.0/rlp-0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "0027bd15b1bb27f9413091e08729c93eb70ef83539e6a275f694a2862c383630"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/udondan/review-loop/releases/download/v0.1.0/rlp-0.1.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6b2dc0beb2f143c43c30f439cb81f6135792744650e494a314158beefa3d79aa"
    end
    on_intel do
      url "https://github.com/udondan/review-loop/releases/download/v0.1.0/rlp-0.1.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7b719db0d11c40f2473743998ccf7ba5d2054b60a696c355b8453cd8ab25c72f"
    end
  end

  def install
    bin.install "rlp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rlp --version")
  end
end
