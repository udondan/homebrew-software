# typed: false
# frozen_string_literal: true

class ReviewLoop < Formula
  desc "Work through the findings of AI review bots on pull requests"
  homepage "https://github.com/udondan/review-loop"
  version "0.1.8"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/udondan/review-loop/releases/download/v0.1.8/rlp-0.1.8-aarch64-apple-darwin.tar.gz"
      sha256 "2e637eabba4daab1f535a13c38e95f09293a4b89c002a5b9dad800f326527e4e"
    end
    on_intel do
      url "https://github.com/udondan/review-loop/releases/download/v0.1.8/rlp-0.1.8-x86_64-apple-darwin.tar.gz"
      sha256 "c99ce9379717b2beea39a786b247b876b9bdcf505b9f65ed8444d78c67ba0de6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/udondan/review-loop/releases/download/v0.1.8/rlp-0.1.8-aarch64-unknown-linux-musl.tar.gz"
      sha256 "fd9b0cfa458e43e5cd5300d56e32edcce0f851adec42101cd9e418eb90cff369"
    end
    on_intel do
      url "https://github.com/udondan/review-loop/releases/download/v0.1.8/rlp-0.1.8-x86_64-unknown-linux-musl.tar.gz"
      sha256 "40374b52a7232477e5a697d425cc982bd4dadca34245b2f0220c7899c121d39c"
    end
  end

  def install
    bin.install "rlp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rlp --version")
  end
end
