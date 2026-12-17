# typed: false
# frozen_string_literal: true

class ReviewLoop < Formula
  desc "Work through the findings of AI review bots on pull requests"
  homepage "https://github.com/udondan/review-loop"
  version "0.1.7"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/udondan/review-loop/releases/download/v0.1.7/rlp-0.1.7-aarch64-apple-darwin.tar.gz"
      sha256 "97764cbdb26eeaa56042695b280ec850ef6c6224c5113593a2d311d22ecb3a0c"
    end
    on_intel do
      url "https://github.com/udondan/review-loop/releases/download/v0.1.7/rlp-0.1.7-x86_64-apple-darwin.tar.gz"
      sha256 "dfb8fdb5725cf38f2d0f38179a308901a82582f1341c084846bca73242c50d22"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/udondan/review-loop/releases/download/v0.1.7/rlp-0.1.7-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5b5848f299a208d097e10013781389666e46e12d8715f7df2618261230bce4f4"
    end
    on_intel do
      url "https://github.com/udondan/review-loop/releases/download/v0.1.7/rlp-0.1.7-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0e8ac5beb9ef9bf7862546fae40b1986bc809d85c9c33987cfa82d0828d89c21"
    end
  end

  def install
    bin.install "rlp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rlp --version")
  end
end
