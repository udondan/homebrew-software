# typed: false
# frozen_string_literal: true

class GegGastro < Formula
  desc "CLI and MCP server for school meal orders on GEG Gastro (unofficial)"
  homepage "https://github.com/udondan/geg-gastro"
  version "1.3.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/udondan/geg-gastro/releases/download/geg-gastro-v1.3.0/geg-gastro-1.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "145bd6873359274db4f87ae14fd541bc23f55691bbf272cff6b3cbb61ba74852"
    end
    on_intel do
      url "https://github.com/udondan/geg-gastro/releases/download/geg-gastro-v1.3.0/geg-gastro-1.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "1589a5165215ed1c53d26bbb7c456e4f1a2f04ed831e128f33b5a47e033f86d5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/udondan/geg-gastro/releases/download/geg-gastro-v1.3.0/geg-gastro-1.3.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ca4000a9c38889dbae13182197f99ca7b6ec02abbaef946eb19305c4340513cf"
    end
    on_intel do
      url "https://github.com/udondan/geg-gastro/releases/download/geg-gastro-v1.3.0/geg-gastro-1.3.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "28911019a52892bf9f65e079ecdb68189df78554c49ee9a9cf219bb87841ba42"
    end
  end

  def install
    bin.install "geg-gastro"
    bash_completion.install "completions/geg-gastro.bash" => "geg-gastro"
    zsh_completion.install "completions/_geg-gastro"
    fish_completion.install "completions/geg-gastro.fish"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/geg-gastro --version")
  end
end
