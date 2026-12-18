# typed: false
# frozen_string_literal: true

class ReviewLoop < Formula
  desc "Work through the findings of AI review bots on pull requests"
  homepage "https://github.com/udondan/review-loop"
  version "0.1.10"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/udondan/review-loop/releases/download/v0.1.10/rlp-0.1.10-aarch64-apple-darwin.tar.gz"
      sha256 "700f25aa5c2771ae61cb167c35849cd658a47e1a634630c93fc430163b815d6a"
    end
    on_intel do
      url "https://github.com/udondan/review-loop/releases/download/v0.1.10/rlp-0.1.10-x86_64-apple-darwin.tar.gz"
      sha256 "2925a93c1319895486ebfffca87d3eed501271afc7396d04acce4041f598bbe6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/udondan/review-loop/releases/download/v0.1.10/rlp-0.1.10-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ecd4755e9c885917c76e154bb10e837e9ddb6fa5f5b30fd833bca8754620317d"
    end
    on_intel do
      url "https://github.com/udondan/review-loop/releases/download/v0.1.10/rlp-0.1.10-x86_64-unknown-linux-musl.tar.gz"
      sha256 "db28fb2c45e7bb4967444de4cd7daa75b5e59d88adcdc8f59f7ec084642bb9ae"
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
