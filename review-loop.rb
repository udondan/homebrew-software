# typed: false
# frozen_string_literal: true

class ReviewLoop < Formula
  desc "Work through the findings of AI review bots on pull requests"
  homepage "https://github.com/udondan/review-loop"
  version "0.3.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/udondan/review-loop/releases/download/v0.3.0/rlp-0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "03ea0e351b9cafee0a651155da19e6c2796e3d2d4f578d08cbe2b86d9bded2da"
    end
    on_intel do
      url "https://github.com/udondan/review-loop/releases/download/v0.3.0/rlp-0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "f9c8275e553e44b87fa4f4d8414e3e6957907be281976fde197cff8cc02f74e2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/udondan/review-loop/releases/download/v0.3.0/rlp-0.3.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "35f4fef493a86c72c08344af6b947514cea4a519176c3edf28339c374d6b18d4"
    end
    on_intel do
      url "https://github.com/udondan/review-loop/releases/download/v0.3.0/rlp-0.3.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "08bd709b58c3250c8600b47da6f931fdd73a3680324fd06acd685621d678333b"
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
