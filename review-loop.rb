# typed: false
# frozen_string_literal: true

class ReviewLoop < Formula
  desc "Work through the findings of AI review bots on pull requests"
  homepage "https://github.com/udondan/review-loop"
  version "0.1.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/udondan/review-loop/releases/download/v0.1.1/rlp-0.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "490a24562faffec2433b0930fd42fcef5c615790f22f5e263305f9168f05aee9"
    end
    on_intel do
      url "https://github.com/udondan/review-loop/releases/download/v0.1.1/rlp-0.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "8790e11a7b94a7bda02cefb34591f14ec2eac0239077b54b2d3dcde5780bf109"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/udondan/review-loop/releases/download/v0.1.1/rlp-0.1.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1bc0dd94f9b99f86b745b6ae782a84adca7d43effd29601d08af80175cd3cd88"
    end
    on_intel do
      url "https://github.com/udondan/review-loop/releases/download/v0.1.1/rlp-0.1.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "61159ba2d811965a099f326e9caac86f1f6fa1f7ece297633a216657aabeb183"
    end
  end

  def install
    bin.install "rlp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rlp --version")
  end
end
