# typed: false
# frozen_string_literal: true

class Fritz < Formula
  desc "CLI and MCP server for FRITZ!Box routers (unofficial)"
  homepage "https://github.com/udondan/fritz"
  version "0.2.7"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/udondan/fritz/releases/download/fritz-v0.2.7/fritz-0.2.7-aarch64-apple-darwin.tar.gz"
      sha256 "26904e7b95308ad9572488d0aad62dabeeb6e12e0f3fc036a08e7f1f52be9812"
    end
    on_intel do
      url "https://github.com/udondan/fritz/releases/download/fritz-v0.2.7/fritz-0.2.7-x86_64-apple-darwin.tar.gz"
      sha256 "237089257669679403b95e52d5cbe7b6fb874f54a7ccc4ea522776be9d364030"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/udondan/fritz/releases/download/fritz-v0.2.7/fritz-0.2.7-aarch64-unknown-linux-musl.tar.gz"
      sha256 "06adf7c07345f426983f541c5305ef32ff5b0b9907841ae2ebe86c5186b53e89"
    end
    on_intel do
      url "https://github.com/udondan/fritz/releases/download/fritz-v0.2.7/fritz-0.2.7-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9862affc94a98198b03993873355be61265162d025c7ac0600751f51f665fc63"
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
