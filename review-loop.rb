# typed: false
# frozen_string_literal: true

class ReviewLoop < Formula
  desc "Work through the findings of AI review bots on pull requests"
  homepage "https://github.com/udondan/review-loop"
  version "0.3.8"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/udondan/review-loop/releases/download/v0.3.8/rlp-0.3.8-aarch64-apple-darwin.tar.gz"
      sha256 "37c92d39e6e9a7c5fb6327f99dc6d471fdda087e265b16d1a9b879f1c384dbf9"
    end
    on_intel do
      url "https://github.com/udondan/review-loop/releases/download/v0.3.8/rlp-0.3.8-x86_64-apple-darwin.tar.gz"
      sha256 "423015185b475eba7f7edfd38dc7bd9bef7bb5c49374a42751ba0da394a88876"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/udondan/review-loop/releases/download/v0.3.8/rlp-0.3.8-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d805b813785dc5b4405136d707ed2d59025062614bfb3cafb4df90ce07c16d4f"
    end
    on_intel do
      url "https://github.com/udondan/review-loop/releases/download/v0.3.8/rlp-0.3.8-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4dfbb25e94104c1b61704b02f6de55f4f31b22afdae504aa2fe2108de8085bae"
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
