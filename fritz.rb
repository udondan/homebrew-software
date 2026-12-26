# typed: false
# frozen_string_literal: true

class Fritz < Formula
  desc "CLI and MCP server for FRITZ!Box routers (unofficial)"
  homepage "https://github.com/udondan/fritz"
  version "0.2.9"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/udondan/fritz/releases/download/fritz-v0.2.9/fritz-0.2.9-aarch64-apple-darwin.tar.gz"
      sha256 "e4698f82ab8d989a3ea3ae730cb767d8b8e0885647704eeb9dee6a87a24949cc"
    end
    on_intel do
      url "https://github.com/udondan/fritz/releases/download/fritz-v0.2.9/fritz-0.2.9-x86_64-apple-darwin.tar.gz"
      sha256 "39dd504963cf8a78fec081531305dc6eed48c7652e487dbc3b5c46ba5bb2d489"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/udondan/fritz/releases/download/fritz-v0.2.9/fritz-0.2.9-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2bdea1346a6481de789f9e52a63c2879a280e3f203c010ba9d09415557cae43c"
    end
    on_intel do
      url "https://github.com/udondan/fritz/releases/download/fritz-v0.2.9/fritz-0.2.9-x86_64-unknown-linux-musl.tar.gz"
      sha256 "cbc527b2eaa4076d7d3b5f2408aff32fd17e21eef47641455b60396729516636"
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
