# typed: false
# frozen_string_literal: true

class ReviewLoop < Formula
  desc "Work through the findings of AI review bots on pull requests"
  homepage "https://github.com/udondan/review-loop"
  version "0.1.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/udondan/review-loop/releases/download/v0.1.2/rlp-0.1.2-aarch64-apple-darwin.tar.gz"
      sha256 "611febc3a484db35334c2459eda61c93e8d4b4a8043974c008268ef1e10cf680"
    end
    on_intel do
      url "https://github.com/udondan/review-loop/releases/download/v0.1.2/rlp-0.1.2-x86_64-apple-darwin.tar.gz"
      sha256 "11563f63b4fb2e38e530c837c91f2c63e45c275ef015e05d5e1c4a56bcf03f61"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/udondan/review-loop/releases/download/v0.1.2/rlp-0.1.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "28bdfe6817b1a50353c9e802ddad16f88fbf14f64a727a72e910b02ccb7f4948"
    end
    on_intel do
      url "https://github.com/udondan/review-loop/releases/download/v0.1.2/rlp-0.1.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f43afaff6a152ca38cdd82e1c11d1e6d796267c2070098baade2e46f565dc716"
    end
  end

  def install
    bin.install "rlp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rlp --version")
  end
end
