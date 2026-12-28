# typed: false
# frozen_string_literal: true

class ReviewLoop < Formula
  desc "Work through the findings of AI review bots on pull requests"
  homepage "https://github.com/udondan/review-loop"
  version "0.3.6"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/udondan/review-loop/releases/download/v0.3.6/rlp-0.3.6-aarch64-apple-darwin.tar.gz"
      sha256 "a67363e9f16a62a8838573b9e8728149cb06612f3a1c79cdaa8b255cd03fee90"
    end
    on_intel do
      url "https://github.com/udondan/review-loop/releases/download/v0.3.6/rlp-0.3.6-x86_64-apple-darwin.tar.gz"
      sha256 "4f8f8cbd84cf628926786990e3f1428de87731b9469713c879c13e2a959ccaa3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/udondan/review-loop/releases/download/v0.3.6/rlp-0.3.6-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2e6e7f53b6335ebb4a0b88cc2a95b2248d48fbe5100fcdab4d3f5dd00b84c7cc"
    end
    on_intel do
      url "https://github.com/udondan/review-loop/releases/download/v0.3.6/rlp-0.3.6-x86_64-unknown-linux-musl.tar.gz"
      sha256 "67e2ec34b602b3e0a709d5ff06b62f3c6bdb7329e974722186fb16b73d372c23"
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
