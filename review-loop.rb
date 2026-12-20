# typed: false
# frozen_string_literal: true

class ReviewLoop < Formula
  desc "Work through the findings of AI review bots on pull requests"
  homepage "https://github.com/udondan/review-loop"
  version "0.3.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/udondan/review-loop/releases/download/v0.3.1/rlp-0.3.1-aarch64-apple-darwin.tar.gz"
      sha256 "70249b4f2607a2397ee5bbdf6dcb7071f7cc6d96aa3a2f327862d162664a8d7d"
    end
    on_intel do
      url "https://github.com/udondan/review-loop/releases/download/v0.3.1/rlp-0.3.1-x86_64-apple-darwin.tar.gz"
      sha256 "827d28ee7eb70729b660ae1776d5f554190798614ed4214f1eb6cdfb300fa9e4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/udondan/review-loop/releases/download/v0.3.1/rlp-0.3.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "297e9f5ff22bc163d00d4d053e58eca395324ecc921f69bd23a85efd554943cc"
    end
    on_intel do
      url "https://github.com/udondan/review-loop/releases/download/v0.3.1/rlp-0.3.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3bb374afdbede651fb593d70910c2f4d2139fb90978135bcd3529532768597ca"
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
