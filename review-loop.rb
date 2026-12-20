# typed: false
# frozen_string_literal: true

class ReviewLoop < Formula
  desc "Work through the findings of AI review bots on pull requests"
  homepage "https://github.com/udondan/review-loop"
  version "0.3.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/udondan/review-loop/releases/download/v0.3.2/rlp-0.3.2-aarch64-apple-darwin.tar.gz"
      sha256 "c752b477c13dac274f1abe760dc54cef1919311fabfc374de2edfeb31a24e96a"
    end
    on_intel do
      url "https://github.com/udondan/review-loop/releases/download/v0.3.2/rlp-0.3.2-x86_64-apple-darwin.tar.gz"
      sha256 "49cc9194f7fa3b9c0b0410f2d69b1a0646460e6119f8f5b91ab46bb478e97d5b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/udondan/review-loop/releases/download/v0.3.2/rlp-0.3.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "fd798f916a0afea78a710cbcdcf8337fc42b60788258af85851f0df922252586"
    end
    on_intel do
      url "https://github.com/udondan/review-loop/releases/download/v0.3.2/rlp-0.3.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "61c5f1d1c21844c8669344b50c615fe11b826ca3d85a19421c1176189077c900"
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
