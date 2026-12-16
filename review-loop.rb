# typed: false
# frozen_string_literal: true

class ReviewLoop < Formula
  desc "Work through the findings of AI review bots on pull requests"
  homepage "https://github.com/udondan/review-loop"
  version "0.1.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/udondan/review-loop/releases/download/v0.1.3/rlp-0.1.3-aarch64-apple-darwin.tar.gz"
      sha256 "4555c4d037e6510c3d0524ec54721dd54b921fc9164b138b6b83ecfbbcbeb29a"
    end
    on_intel do
      url "https://github.com/udondan/review-loop/releases/download/v0.1.3/rlp-0.1.3-x86_64-apple-darwin.tar.gz"
      sha256 "8797d5c1b7307e19c03de1ff7e2a77145d9d81b4d6e52fbef0d8734369fe3600"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/udondan/review-loop/releases/download/v0.1.3/rlp-0.1.3-aarch64-unknown-linux-musl.tar.gz"
      sha256 "65da1a217be44012a3b2ed34eb11936fdcbe0da32868167381f73055fb3355ad"
    end
    on_intel do
      url "https://github.com/udondan/review-loop/releases/download/v0.1.3/rlp-0.1.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "58685d971241fafec9b0a19df5fcede8beb77cc217f3ab99bd1a29d980f29bd8"
    end
  end

  def install
    bin.install "rlp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rlp --version")
  end
end
