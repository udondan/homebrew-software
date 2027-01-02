# typed: false
# frozen_string_literal: true

class ReviewLoop < Formula
  desc "Work through the findings of AI review bots on pull requests"
  homepage "https://github.com/udondan/review-loop"
  version "0.3.9"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/udondan/review-loop/releases/download/v0.3.9/rlp-0.3.9-aarch64-apple-darwin.tar.gz"
      sha256 "1b378bb176e4d31a854631d805278e9cc4da502ad961763675156f9397765c54"
    end
    on_intel do
      url "https://github.com/udondan/review-loop/releases/download/v0.3.9/rlp-0.3.9-x86_64-apple-darwin.tar.gz"
      sha256 "d2bc0252e1258c0b94385436df7d4c1585e6c074cbb4e0f663008180dfd55790"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/udondan/review-loop/releases/download/v0.3.9/rlp-0.3.9-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e3dbe49b21aaa627bac936fc436733dbbc3c58d693c37296e5cd517d4f850acb"
    end
    on_intel do
      url "https://github.com/udondan/review-loop/releases/download/v0.3.9/rlp-0.3.9-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a7962fb279bb7818f16ab3aac2d574b4b341541cfd4c80e7a536862c02d4b494"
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
