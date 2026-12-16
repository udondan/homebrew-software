# typed: false
# frozen_string_literal: true

class ReviewLoop < Formula
  desc "Work through the findings of AI review bots on pull requests"
  homepage "https://github.com/udondan/review-loop"
  version "0.1.6"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/udondan/review-loop/releases/download/v0.1.6/rlp-0.1.6-aarch64-apple-darwin.tar.gz"
      sha256 "9231e1744e8bd0d8eea5fa44ee228949631dbd62eed71eb0006a545c3432ff5a"
    end
    on_intel do
      url "https://github.com/udondan/review-loop/releases/download/v0.1.6/rlp-0.1.6-x86_64-apple-darwin.tar.gz"
      sha256 "84e61964bf76c7aabcb56802e31b1d197aab5dd4d612776ab3430bd85579cb50"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/udondan/review-loop/releases/download/v0.1.6/rlp-0.1.6-aarch64-unknown-linux-musl.tar.gz"
      sha256 "089555bf23562416cfa45b3cc74eeb649a11724369d1b08e59e30620f74cab3a"
    end
    on_intel do
      url "https://github.com/udondan/review-loop/releases/download/v0.1.6/rlp-0.1.6-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f0b5a85a52bf2924fa52bf49a61e81fb32bb94b6f671548d72f991ea55d3b537"
    end
  end

  def install
    bin.install "rlp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rlp --version")
  end
end
