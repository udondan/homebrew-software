# typed: false
# frozen_string_literal: true

class GegGastro < Formula
  desc "CLI and MCP server for school meal orders on GEG Gastro (unofficial)"
  homepage "https://github.com/udondan/geg-gastro"
  version "1.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/udondan/geg-gastro/releases/download/geg-gastro-v1.0.0/geg-gastro-1.0.0-aarch64-apple-darwin.tar.gz"
      sha256 "7d0b1aaf2f65a291c1f3743435da7db654cf68c2c5b3540e2cb917983b894c0c"
    end
    on_intel do
      url "https://github.com/udondan/geg-gastro/releases/download/geg-gastro-v1.0.0/geg-gastro-1.0.0-x86_64-apple-darwin.tar.gz"
      sha256 "3a7ce755e1e311bf3ee18a931d04e64e6c6e588bfa00442a3790fceb462521c1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/udondan/geg-gastro/releases/download/geg-gastro-v1.0.0/geg-gastro-1.0.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "96f148c909db667515241e8e53256c603642f1c13f6ca5f268e8c920706e4dc1"
    end
    on_intel do
      url "https://github.com/udondan/geg-gastro/releases/download/geg-gastro-v1.0.0/geg-gastro-1.0.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "50248f16e166592072191a3b41cfe2b1f464a53a9a7b6c724c9860cbaed543ab"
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
