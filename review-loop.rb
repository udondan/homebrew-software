# typed: false
# frozen_string_literal: true

class ReviewLoop < Formula
  desc "Work through the findings of AI review bots on pull requests"
  homepage "https://github.com/udondan/review-loop"
  version "0.1.4"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/udondan/review-loop/releases/download/v0.1.4/rlp-0.1.4-aarch64-apple-darwin.tar.gz"
      sha256 "1b9beaf5b651d1697be21f615151f95db95504050951d49c14218b31fd1fa969"
    end
    on_intel do
      url "https://github.com/udondan/review-loop/releases/download/v0.1.4/rlp-0.1.4-x86_64-apple-darwin.tar.gz"
      sha256 "df1b1881c256671897bb2caeea0bb3dc904b27ca031911f505cf9d9d495f686e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/udondan/review-loop/releases/download/v0.1.4/rlp-0.1.4-aarch64-unknown-linux-musl.tar.gz"
      sha256 "fe47fd4ceabf146b3d4838c0c80fdc10d084931da664c7ada7357ffa23352628"
    end
    on_intel do
      url "https://github.com/udondan/review-loop/releases/download/v0.1.4/rlp-0.1.4-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f2544cd6a09789829699e7766ee286290514416a867d52755225d9456b3820f7"
    end
  end

  def install
    bin.install "rlp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rlp --version")
  end
end
