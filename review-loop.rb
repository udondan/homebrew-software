# typed: false
# frozen_string_literal: true

class ReviewLoop < Formula
  desc "Work through the findings of AI review bots on pull requests"
  homepage "https://github.com/udondan/review-loop"
  version "0.3.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/udondan/review-loop/releases/download/v0.3.3/rlp-0.3.3-aarch64-apple-darwin.tar.gz"
      sha256 "2f15ef7fae579c46ac0591801278fda6e4a5188e67eb6370228ea9d0f3a30949"
    end
    on_intel do
      url "https://github.com/udondan/review-loop/releases/download/v0.3.3/rlp-0.3.3-x86_64-apple-darwin.tar.gz"
      sha256 "79eaa339dc2ef7feaeea4260d8f7d4fb2dbe724fe3ba80d7333185f8d4c56e6b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/udondan/review-loop/releases/download/v0.3.3/rlp-0.3.3-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7f929be296446404025c2634b18029fdb891a6cc8530ea64d0a68cf14ed26f1a"
    end
    on_intel do
      url "https://github.com/udondan/review-loop/releases/download/v0.3.3/rlp-0.3.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "00c63d5dc28cc4e411516e1f78d254aa60da325a39144ee6b738d871458d0fd4"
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
