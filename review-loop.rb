# typed: false
# frozen_string_literal: true

class ReviewLoop < Formula
  desc "Work through the findings of AI review bots on pull requests"
  homepage "https://github.com/udondan/review-loop"
  version "0.3.7"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/udondan/review-loop/releases/download/v0.3.7/rlp-0.3.7-aarch64-apple-darwin.tar.gz"
      sha256 "619c130d0a6b6c0a274b4d039f971e2369dc09aecb347e01d0be8452167d8586"
    end
    on_intel do
      url "https://github.com/udondan/review-loop/releases/download/v0.3.7/rlp-0.3.7-x86_64-apple-darwin.tar.gz"
      sha256 "439cc0b11f937a91990c0cb720f27ac2d0802ff22ef7cafed2f9c684d1d81ee6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/udondan/review-loop/releases/download/v0.3.7/rlp-0.3.7-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8ffe81b8fedef2c1691b2344da5fcb435f3c150fe483987d911f9f2aad9fba4d"
    end
    on_intel do
      url "https://github.com/udondan/review-loop/releases/download/v0.3.7/rlp-0.3.7-x86_64-unknown-linux-musl.tar.gz"
      sha256 "add60fdd45f71a54a006e9e5bdbe3953ba2971067eb84f880dc869a8131100f6"
    end
  end

  def install
    bin.install "rlp"
  end

  # post_install runs with a temporary HOME and can't reach the agents, so
  # rlp updates its plugins by itself the first time the new version runs.
  def caveats
    <<~TEXT
      Install the plugin for Claude Code or Codex with:
        rlp plugin install claude
        rlp plugin install codex
      A newer rlp updates the installed plugins the first time it runs.
    TEXT
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rlp --version")
  end
end
