# typed: false
# frozen_string_literal: true

class ReviewLoop < Formula
  desc "Work through the findings of AI review bots on pull requests"
  homepage "https://github.com/udondan/review-loop"
  version "0.1.9"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/udondan/review-loop/releases/download/v0.1.9/rlp-0.1.9-aarch64-apple-darwin.tar.gz"
      sha256 "31a796f370bae224f89c0ea84dbd5e13a3eb383d97fd91d04da219e731617bbf"
    end
    on_intel do
      url "https://github.com/udondan/review-loop/releases/download/v0.1.9/rlp-0.1.9-x86_64-apple-darwin.tar.gz"
      sha256 "8db6a366183b4f3b5c8816a1773916f701c9f22be5365be5acef7efc5b9b64bd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/udondan/review-loop/releases/download/v0.1.9/rlp-0.1.9-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2cf239f5d85b9c2bb1727407452bb9b09f7774fd163eae69e96a2ee35b4d3dba"
    end
    on_intel do
      url "https://github.com/udondan/review-loop/releases/download/v0.1.9/rlp-0.1.9-x86_64-unknown-linux-musl.tar.gz"
      sha256 "de567f964d0c109cfe54a943bde8696793de9f6e226772f0099dd77f2ce16aa7"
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
