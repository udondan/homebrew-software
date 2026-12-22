# typed: false
# frozen_string_literal: true

class ReviewLoop < Formula
  desc "Work through the findings of AI review bots on pull requests"
  homepage "https://github.com/udondan/review-loop"
  version "0.3.4"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/udondan/review-loop/releases/download/v0.3.4/rlp-0.3.4-aarch64-apple-darwin.tar.gz"
      sha256 "d0e0217e54970fe28dfa444cef3d0a8187b159b7f90878b87df6a14ff0abedf6"
    end
    on_intel do
      url "https://github.com/udondan/review-loop/releases/download/v0.3.4/rlp-0.3.4-x86_64-apple-darwin.tar.gz"
      sha256 "4952ca08b16fd0a7ef0688c5f8f1a71c639242a6745ba87c7cc760060de3c2ac"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/udondan/review-loop/releases/download/v0.3.4/rlp-0.3.4-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ded115f3ea60d42e410c8183726dd8e934ab97e312fb261d8922ef4aa5c759e6"
    end
    on_intel do
      url "https://github.com/udondan/review-loop/releases/download/v0.3.4/rlp-0.3.4-x86_64-unknown-linux-musl.tar.gz"
      sha256 "27ae14d89f623978e817b639cfd47e467a15b342b85952b31c35e5706fc97aca"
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
