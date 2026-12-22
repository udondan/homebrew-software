# typed: false
# frozen_string_literal: true

class Fritz < Formula
  desc "CLI and MCP server for FRITZ!Box routers (unofficial)"
  homepage "https://github.com/udondan/fritz"
  version "0.2.8"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/udondan/fritz/releases/download/fritz-v0.2.8/fritz-0.2.8-aarch64-apple-darwin.tar.gz"
      sha256 "929fa458e8391d78d4e8118191208ee3e60df5bb2a9ad43d3a5d0369809edcc5"
    end
    on_intel do
      url "https://github.com/udondan/fritz/releases/download/fritz-v0.2.8/fritz-0.2.8-x86_64-apple-darwin.tar.gz"
      sha256 "217176be968dcb279b1daeb2eb3610c3641874a9d8f8d32f7c9dd0dba87154ea"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/udondan/fritz/releases/download/fritz-v0.2.8/fritz-0.2.8-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2e86f6726e42bf5a33b4231b5cced57638e8f34ba27927061c68ef2980cdbfa8"
    end
    on_intel do
      url "https://github.com/udondan/fritz/releases/download/fritz-v0.2.8/fritz-0.2.8-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1c55c26c666487783327a92163f696a4fc621c21a6ef9918500883825b9bf086"
    end
  end

  def install
    bin.install "fritz"
    bash_completion.install "completions/fritz.bash" => "fritz"
    zsh_completion.install "completions/_fritz"
    fish_completion.install "completions/fritz.fish"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fritz --version")
  end
end
