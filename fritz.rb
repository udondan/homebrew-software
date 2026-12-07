# typed: false
# frozen_string_literal: true

class Fritz < Formula
  desc "CLI and MCP server for FRITZ!Box routers (unofficial)"
  homepage "https://github.com/udondan/fritz"
  version "0.2.6"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/udondan/fritz/releases/download/fritz-v0.2.6/fritz-0.2.6-aarch64-apple-darwin.tar.gz"
      sha256 "85e7820bc835cf4264f4d02e39cb07f9dc4563a1da53cc406f9fda1ed66eeb22"
    end
    on_intel do
      url "https://github.com/udondan/fritz/releases/download/fritz-v0.2.6/fritz-0.2.6-x86_64-apple-darwin.tar.gz"
      sha256 "c09c2bd02d94e29874d9d5bfd0c86945b46477f6a4a701b0b611b459b44db3fb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/udondan/fritz/releases/download/fritz-v0.2.6/fritz-0.2.6-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c21f809c1f64fe94eacfa57c82cd26e878c509013de15e2a858e3d4c420a051c"
    end
    on_intel do
      url "https://github.com/udondan/fritz/releases/download/fritz-v0.2.6/fritz-0.2.6-x86_64-unknown-linux-musl.tar.gz"
      sha256 "36c1d323999b047bc36c447865b19df8be902dc454a39391c24b8649b7d4e02c"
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
