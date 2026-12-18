# typed: false
# frozen_string_literal: true

class ReviewLoop < Formula
  desc "Work through the findings of AI review bots on pull requests"
  homepage "https://github.com/udondan/review-loop"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/udondan/review-loop/releases/download/v0.2.0/rlp-0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "cc38af441407a243a7c7c763f760e06399eb7c6860209d535110a08cc45b9dd5"
    end
    on_intel do
      url "https://github.com/udondan/review-loop/releases/download/v0.2.0/rlp-0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "73f76c7b50ee25bddd6d844e194df5c99a4104d71a2f948e6abb3390c9262de8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/udondan/review-loop/releases/download/v0.2.0/rlp-0.2.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ae261906c83af89f19b830b87148239bfaff5dec0462984b46853bbf738570f5"
    end
    on_intel do
      url "https://github.com/udondan/review-loop/releases/download/v0.2.0/rlp-0.2.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "44e3da9bc11b93165fddf14a2d0165130e798d724166cc757a211560554ba504"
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
