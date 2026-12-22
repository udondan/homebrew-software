# typed: false
# frozen_string_literal: true

class ReviewLoop < Formula
  desc "Work through the findings of AI review bots on pull requests"
  homepage "https://github.com/udondan/review-loop"
  version "0.3.5"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/udondan/review-loop/releases/download/v0.3.5/rlp-0.3.5-aarch64-apple-darwin.tar.gz"
      sha256 "461dec67d8a779dc3bca1e9a1a8c946d6eeb7f9369653ca1b2832e6cfd056ed9"
    end
    on_intel do
      url "https://github.com/udondan/review-loop/releases/download/v0.3.5/rlp-0.3.5-x86_64-apple-darwin.tar.gz"
      sha256 "35b3c5819bb9f00b984831d7e5df112b764d762c51b08a86fa8beef7614d454d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/udondan/review-loop/releases/download/v0.3.5/rlp-0.3.5-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c5f761796d5dca98d6bc9ca6f63379ba77390276f61e44606fcbef7c2af13df5"
    end
    on_intel do
      url "https://github.com/udondan/review-loop/releases/download/v0.3.5/rlp-0.3.5-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2ca536d3bbe4823bef0c01bcc4ed61e43eb700aece2501f3d85eaa8ac1b6d456"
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
